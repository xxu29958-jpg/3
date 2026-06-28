#!/usr/bin/env python3
"""Export native Android ELF libraries to assembly, symbols, and strings."""

from __future__ import annotations

import argparse
import json
import re
from collections import defaultdict
from dataclasses import dataclass
from pathlib import Path
from typing import Iterable

from capstone import (
    CS_ARCH_ARM,
    CS_ARCH_ARM64,
    CS_MODE_ARM,
    CS_MODE_LITTLE_ENDIAN,
    CS_MODE_THUMB,
    Cs,
)
from elftools.elf.elffile import ELFFile
from elftools.elf.sections import SymbolTableSection


SHF_EXECINSTR = 0x4
PF_X = 0x1
PRINTABLE_RE = re.compile(rb"[\x20-\x7e]{5,}")


@dataclass(frozen=True)
class Symbol:
    name: str
    value: int
    size: int
    sym_type: str
    bind: str
    section: str
    table: str


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=Path.cwd())
    parser.add_argument(
        "--input",
        type=Path,
        default=None,
        help="Input lib root, default: <root>/decrypted_full_apk/lib",
    )
    parser.add_argument(
        "--output",
        type=Path,
        default=None,
        help="Output root, default: <root>/native_disasm",
    )
    parser.add_argument(
        "--min-string",
        type=int,
        default=5,
        help="Minimum ASCII string length to export",
    )
    parser.add_argument(
        "--scope",
        choices=("segments", "sections"),
        default="segments",
        help="Disassemble executable PT_LOAD segments by default; sections is narrower.",
    )
    parser.add_argument(
        "--arm-default",
        choices=("thumb", "arm"),
        default="thumb",
        help="ARMv7 mode used for bytes not covered by mapping symbols.",
    )
    return parser.parse_args()


def normalize_arm_address(machine: str, value: int) -> int:
    if machine == "EM_ARM":
        return value & ~1
    return value


def iter_symbols(elf: ELFFile, machine: str) -> list[Symbol]:
    symbols: list[Symbol] = []
    for section in elf.iter_sections():
        if not isinstance(section, SymbolTableSection):
            continue
        for sym in section.iter_symbols():
            name = sym.name
            if not name:
                continue
            value = normalize_arm_address(machine, int(sym["st_value"]))
            symbols.append(
                Symbol(
                    name=name,
                    value=value,
                    size=int(sym["st_size"]),
                    sym_type=str(sym["st_info"]["type"]),
                    bind=str(sym["st_info"]["bind"]),
                    section=str(sym["st_shndx"]),
                    table=section.name,
                )
            )
    symbols.sort(key=lambda item: (item.value, item.name, item.table))
    return symbols


def symbol_labels(symbols: Iterable[Symbol]) -> dict[int, list[str]]:
    labels: dict[int, list[str]] = defaultdict(list)
    for sym in symbols:
        if sym.value and sym.sym_type in {"STT_FUNC", "STT_OBJECT", "STT_NOTYPE"}:
            if sym.name not in labels[sym.value]:
                labels[sym.value].append(sym.name)
    return labels


def write_symbols(path: Path, symbols: list[Symbol]) -> None:
    with path.open("w", encoding="utf-8", newline="\n") as handle:
        handle.write("address,size,type,bind,section,table,name\n")
        for sym in symbols:
            escaped = sym.name.replace('"', '""')
            handle.write(
                f"0x{sym.value:016x},{sym.size},{sym.sym_type},{sym.bind},"
                f"{sym.section},{sym.table},\"{escaped}\"\n"
            )


def write_strings(path: Path, data: bytes, min_len: int) -> int:
    count = 0
    pattern = re.compile(rb"[\x20-\x7e]{" + str(min_len).encode("ascii") + rb",}")
    with path.open("w", encoding="utf-8", newline="\n") as handle:
        for match in pattern.finditer(data):
            text = match.group(0).decode("utf-8", errors="replace")
            handle.write(f"0x{match.start():08x} {text}\n")
            count += 1
    return count


def executable_sections(elf: ELFFile) -> list:
    sections = []
    for section in elf.iter_sections():
        flags = int(section["sh_flags"])
        if flags & SHF_EXECINSTR:
            sections.append(section)
    return sections


def executable_segments(elf: ELFFile) -> list[tuple[str, int, int, bytes]]:
    segments = []
    for index, segment in enumerate(elf.iter_segments()):
        if segment["p_type"] != "PT_LOAD":
            continue
        if not (int(segment["p_flags"]) & PF_X):
            continue
        size = int(segment["p_filesz"])
        if size <= 0:
            continue
        address = int(segment["p_vaddr"])
        name = f"PT_LOAD[{index}]"
        segments.append((name, address, size, segment.data()))
    return segments


def mapping_kind(name: str) -> str | None:
    if name == "$a" or name.startswith("$a."):
        return "arm"
    if name == "$t" or name.startswith("$t."):
        return "thumb"
    if name == "$d" or name.startswith("$d."):
        return "data"
    return None


def arm_mapping_regions_range(
    start: int, size: int, symbols: list[Symbol], default_mode: str = "thumb"
) -> list[tuple[int, int, str]]:
    end = start + size
    points: list[tuple[int, str]] = []
    for sym in symbols:
        kind = mapping_kind(sym.name)
        if kind and start <= sym.value < end:
            points.append((sym.value, kind))
    points.sort(key=lambda item: item[0])
    compact: list[tuple[int, str]] = []
    for addr, kind in points:
        if compact and compact[-1][0] == addr:
            compact[-1] = (addr, kind)
        else:
            compact.append((addr, kind))
    if not compact or compact[0][0] > start:
        compact.insert(0, (start, default_mode))

    regions: list[tuple[int, int, str]] = []
    for index, (addr, kind) in enumerate(compact):
        next_addr = compact[index + 1][0] if index + 1 < len(compact) else end
        if next_addr > addr:
            regions.append((addr, next_addr, kind))
    return regions


def arm_mapping_regions(
    section, symbols: list[Symbol], default_mode: str = "thumb"
) -> list[tuple[int, int, str]]:
    return arm_mapping_regions_range(
        int(section["sh_addr"]), int(section["sh_size"]), symbols, default_mode
    )


def make_disassembler(machine: str, mode_name: str | None = None) -> Cs:
    if machine == "EM_AARCH64":
        md = Cs(CS_ARCH_ARM64, CS_MODE_LITTLE_ENDIAN)
    elif machine == "EM_ARM":
        mode = CS_MODE_THUMB if mode_name == "thumb" else CS_MODE_ARM
        md = Cs(CS_ARCH_ARM, mode | CS_MODE_LITTLE_ENDIAN)
    else:
        raise ValueError(f"Unsupported ELF machine: {machine}")
    md.detail = False
    md.skipdata = True
    return md


def emit_labels(handle, labels: dict[int, list[str]], address: int) -> None:
    names = labels.get(address)
    if not names:
        return
    for name in names:
        handle.write(f"\n{name}:\n")


def emit_byte_dump(handle, data: bytes, base_addr: int, labels: dict[int, list[str]]) -> int:
    byte_count = 0
    for offset in range(0, len(data), 16):
        address = base_addr + offset
        emit_labels(handle, labels, address)
        chunk = data[offset : offset + 16]
        values = ", ".join(f"0x{byte:02x}" for byte in chunk)
        handle.write(f"0x{address:016x}: .byte {values}\n")
        byte_count += len(chunk)
    return byte_count


def disassemble_region(
    handle,
    machine: str,
    mode_name: str,
    data: bytes,
    base_addr: int,
    labels: dict[int, list[str]],
) -> tuple[int, int]:
    md = make_disassembler(machine, mode_name)
    instruction_count = 0
    covered = 0
    for insn in md.disasm(data, base_addr):
        if insn.address < base_addr:
            continue
        if insn.address > base_addr + covered:
            gap_start = covered
            gap_len = insn.address - (base_addr + covered)
            emit_byte_dump(handle, data[gap_start : gap_start + gap_len], base_addr + gap_start, labels)
            covered += gap_len
        emit_labels(handle, labels, insn.address)
        bytes_hex = insn.bytes.hex(" ")
        handle.write(
            f"0x{insn.address:016x}: {bytes_hex:<24} {insn.mnemonic:<12} {insn.op_str}\n"
        )
        instruction_count += 1
        covered = (insn.address - base_addr) + len(insn.bytes)
    if covered < len(data):
        emit_byte_dump(handle, data[covered:], base_addr + covered, labels)
    return instruction_count, len(data)


def disassemble_elf(
    so_path: Path, out_dir: Path, min_string: int, scope: str, arm_default: str
) -> dict:
    abi = so_path.parent.name
    out_abi = out_dir / abi
    out_abi.mkdir(parents=True, exist_ok=True)
    asm_path = out_abi / f"{so_path.name}.asm"
    sym_path = out_abi / f"{so_path.name}.symbols.csv"
    str_path = out_abi / f"{so_path.name}.strings.txt"

    raw = so_path.read_bytes()
    string_count = write_strings(str_path, raw, min_string)

    with so_path.open("rb") as handle:
        elf = ELFFile(handle)
        machine = str(elf["e_machine"])
        elf_class = elf.elfclass
        entry = int(elf["e_entry"])
        symbols = iter_symbols(elf, machine)
        labels = symbol_labels(symbols)
        exec_sections = executable_sections(elf)
        exec_segments = executable_segments(elf)
        write_symbols(sym_path, symbols)

        total_instructions = 0
        total_exec_bytes = 0
        region_summaries = []

        with asm_path.open("w", encoding="utf-8", newline="\n") as asm:
            asm.write(f"; Input: {so_path}\n")
            asm.write(f"; Machine: {machine}\n")
            asm.write(f"; ELF class: {elf_class}\n")
            asm.write(f"; Entry: 0x{entry:016x}\n")
            asm.write(f"; Symbols: {len(symbols)}\n")
            asm.write(f"; Scope: executable {scope}\n")
            if machine == "EM_ARM":
                asm.write(f"; ARM default mode: {arm_default}\n")
            asm.write(f"; Executable segments: {len(exec_segments)}\n")
            asm.write(f"; Executable sections: {len(exec_sections)}\n\n")

            if scope == "segments":
                exec_regions = exec_segments
            else:
                exec_regions = [
                    (
                        section.name,
                        int(section["sh_addr"]),
                        int(section["sh_size"]),
                        section.data(),
                    )
                    for section in exec_sections
                ]

            for name, address, size, data in exec_regions:
                asm.write(
                    f"\n; {scope[:-1]} {name} addr=0x{address:016x} size=0x{size:x}\n"
                )

                before = total_instructions
                if machine == "EM_ARM":
                    for start, end, kind in arm_mapping_regions_range(
                        address, size, symbols, arm_default
                    ):
                        offset = start - address
                        region_data = data[offset : offset + (end - start)]
                        asm.write(
                            f"\n; region {kind} addr=0x{start:016x} size=0x{len(region_data):x}\n"
                        )
                        if kind == "data":
                            emit_byte_dump(asm, region_data, start, labels)
                            total_exec_bytes += len(region_data)
                        else:
                            count, byte_count = disassemble_region(
                                asm, machine, kind, region_data, start, labels
                            )
                            total_instructions += count
                            total_exec_bytes += byte_count
                else:
                    count, byte_count = disassemble_region(
                        asm, machine, "arm64", data, address, labels
                    )
                    total_instructions += count
                    total_exec_bytes += byte_count

                region_summaries.append(
                    {
                        "name": name,
                        "address": address,
                        "size": size,
                        "instructions": total_instructions - before,
                    }
                )

    return {
        "input": so_path.as_posix(),
        "abi": abi,
        "machine": machine,
        "elf_class": elf_class,
        "entry": entry,
        "size": so_path.stat().st_size,
        "outputs": {
            "asm": asm_path.as_posix(),
            "symbols": sym_path.as_posix(),
            "strings": str_path.as_posix(),
        },
        "symbols": len(symbols),
        "strings": string_count,
        "scope": scope,
        "executable_regions": region_summaries,
        "executable_sections": region_summaries if scope == "sections" else [],
        "declared_executable_sections": [
            {
                "name": section.name,
                "address": int(section["sh_addr"]),
                "size": int(section["sh_size"]),
            }
            for section in exec_sections
        ],
        "total_instructions": total_instructions,
        "total_executable_bytes": total_exec_bytes,
    }


def main() -> int:
    args = parse_args()
    root = args.root.resolve()
    input_root = (args.input or (root / "decrypted_full_apk" / "lib")).resolve()
    output_root = (args.output or (root / "native_disasm")).resolve()
    output_root.mkdir(parents=True, exist_ok=True)

    libs = sorted(input_root.rglob("*.so"))
    results = []
    failures = []
    for index, so_path in enumerate(libs, start=1):
        print(f"[{index}/{len(libs)}] {so_path}")
        try:
            results.append(
                disassemble_elf(
                    so_path, output_root, args.min_string, args.scope, args.arm_default
                )
            )
        except Exception as exc:  # Keep going across independent libraries.
            failures.append({"input": so_path.as_posix(), "error": repr(exc)})
            print(f"  failed: {exc!r}")

    manifest = {
        "input_root": input_root.as_posix(),
        "output_root": output_root.as_posix(),
        "libraries": results,
        "failures": failures,
        "scope": args.scope,
        "arm_default": args.arm_default,
        "library_count": len(results),
        "failure_count": len(failures),
        "total_instructions": sum(item["total_instructions"] for item in results),
        "total_executable_bytes": sum(item["total_executable_bytes"] for item in results),
    }
    manifest_path = output_root / "NATIVE_DISASM_MANIFEST.json"
    manifest_path.write_text(json.dumps(manifest, ensure_ascii=False, indent=2), "utf-8")

    print(f"Wrote {manifest_path}")
    print(f"Libraries disassembled: {len(results)}")
    print(f"Failures: {len(failures)}")
    print(f"Instructions: {manifest['total_instructions']}")
    return 0 if not failures else 1


if __name__ == "__main__":
    raise SystemExit(main())
