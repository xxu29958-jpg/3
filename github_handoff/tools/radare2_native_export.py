#!/usr/bin/env python3
"""Export native Android ELF libraries with official radare2 tools."""

from __future__ import annotations

import argparse
import json
import subprocess
import tempfile
from dataclasses import dataclass
from pathlib import Path

from elftools.elf.elffile import ELFFile
from elftools.elf.sections import SymbolTableSection


PF_X = 0x1


@dataclass(frozen=True)
class MappingSymbol:
    address: int
    kind: str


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
        help="Output root, default: <root>/native_radare2",
    )
    parser.add_argument(
        "--r2-bin",
        type=Path,
        default=Path(
            r"E:\trssgshz_reverse_tools\radare2-6.1.8-w64\radare2-6.1.8-w64\bin"
        ),
        help="Directory containing radare2.exe and rabin2.exe",
    )
    parser.add_argument(
        "--analyze",
        action="store_true",
        help="Deprecated compatibility flag; chunk export uses rasm2 without analysis.",
    )
    parser.add_argument(
        "--chunk-size",
        type=int,
        default=1024 * 1024,
        help="Bytes passed to rasm2 per invocation.",
    )
    parser.add_argument(
        "--arm-default",
        choices=("thumb", "arm"),
        default="thumb",
        help="ARMv7 mode used for bytes not covered by mapping symbols.",
    )
    return parser.parse_args()


def executable_segments(elf_path: Path) -> list[dict]:
    with elf_path.open("rb") as handle:
        elf = ELFFile(handle)
        segments = []
        for index, segment in enumerate(elf.iter_segments()):
            if segment["p_type"] != "PT_LOAD":
                continue
            if not (int(segment["p_flags"]) & PF_X):
                continue
            size = int(segment["p_filesz"])
            if size <= 0:
                continue
            segments.append(
                {
                    "index": index,
                    "offset": int(segment["p_offset"]),
                    "vaddr": int(segment["p_vaddr"]),
                    "filesz": size,
                    "memsz": int(segment["p_memsz"]),
                    "flags": int(segment["p_flags"]),
                }
            )
    return segments


def elf_machine(elf_path: Path) -> str:
    with elf_path.open("rb") as handle:
        return str(ELFFile(handle)["e_machine"])


def mapping_kind(name: str) -> str | None:
    if name == "$a" or name.startswith("$a."):
        return "arm"
    if name == "$t" or name.startswith("$t."):
        return "thumb"
    if name == "$d" or name.startswith("$d."):
        return "data"
    return None


def arm_mapping_symbols(elf_path: Path) -> list[MappingSymbol]:
    mappings: list[MappingSymbol] = []
    with elf_path.open("rb") as handle:
        elf = ELFFile(handle)
        for section in elf.iter_sections():
            if not isinstance(section, SymbolTableSection):
                continue
            for symbol in section.iter_symbols():
                kind = mapping_kind(symbol.name)
                if not kind:
                    continue
                mappings.append(MappingSymbol(int(symbol["st_value"]) & ~1, kind))
    return sorted(mappings, key=lambda item: item.address)


def regions_for_segment(
    segment: dict, machine: str, mappings: list[MappingSymbol], arm_default: str
) -> list[dict]:
    start = segment["vaddr"]
    end = start + segment["filesz"]
    if machine == "EM_AARCH64":
        return [{"start": start, "end": end, "kind": "arm64"}]
    if machine != "EM_ARM":
        return [{"start": start, "end": end, "kind": "unknown"}]

    points = [item for item in mappings if start <= item.address < end]
    if not points or points[0].address > start:
        points.insert(0, MappingSymbol(start, arm_default))

    compact: list[MappingSymbol] = []
    for point in points:
        if compact and compact[-1].address == point.address:
            compact[-1] = point
        else:
            compact.append(point)

    regions = []
    for index, point in enumerate(compact):
        next_addr = compact[index + 1].address if index + 1 < len(compact) else end
        if next_addr > point.address:
            regions.append({"start": point.address, "end": next_addr, "kind": point.kind})
    return regions


def run_capture(command: list[str], output: Path | None = None) -> dict:
    if output is None:
        completed = subprocess.run(command, text=True, capture_output=True)
        return {
            "returncode": completed.returncode,
            "stdout": completed.stdout,
            "stderr": completed.stderr,
        }

    with output.open("w", encoding="utf-8", errors="replace", newline="\n") as handle:
        completed = subprocess.run(command, text=True, stdout=handle, stderr=subprocess.PIPE)
    return {"returncode": completed.returncode, "stderr": completed.stderr}


def export_with_rabin2(rabin2: Path, so_path: Path, out_dir: Path) -> dict:
    tasks = {
        "info": ["-I"],
        "sections": ["-S"],
        "imports": ["-i"],
        "exports": ["-E"],
        "symbols": ["-s"],
        "strings": ["-z"],
        "libraries": ["-l"],
        "relocs": ["-R"],
    }
    outputs = {}
    errors = {}
    for name, flags in tasks.items():
        path = out_dir / f"{so_path.name}.{name}.txt"
        command = [str(rabin2), *flags, str(so_path)]
        result = run_capture(command, path)
        outputs[name] = path.as_posix()
        if result["returncode"] != 0:
            errors[name] = result["stderr"]
    return {"outputs": outputs, "errors": errors}


def export_disasm(
    rasm2: Path,
    so_path: Path,
    out_dir: Path,
    segments: list[dict],
    chunk_size: int,
    arm_default: str,
) -> dict:
    asm_path = out_dir / f"{so_path.name}.asm"
    errors = []
    raw = so_path.read_bytes()
    machine = elf_machine(so_path)
    mappings = arm_mapping_symbols(so_path) if machine == "EM_ARM" else []

    with asm_path.open("w", encoding="utf-8", errors="replace", newline="\n") as asm:
        asm.write(f"; Input: {so_path}\n")
        asm.write("; Tool: rasm2 from radare2\n")
        asm.write(f"; Machine: {machine}\n")
        if machine == "EM_ARM":
            asm.write(f"; ARM default mode: {arm_default}\n")
            asm.write(f"; ARM mapping symbols: {len(mappings)}\n")
        asm.write(f"; Chunk size: {chunk_size}\n")
        asm.write(f"; Executable PT_LOAD segments: {len(segments)}\n\n")
        for segment in segments:
            asm.write(
                f"\n; PT_LOAD[{segment['index']}] "
                f"offset=0x{segment['offset']:x} vaddr=0x{segment['vaddr']:x} "
                f"filesz=0x{segment['filesz']:x} memsz=0x{segment['memsz']:x} "
                f"flags=0x{segment['flags']:x}\n"
            )
            for region in regions_for_segment(segment, machine, mappings, arm_default):
                kind = region["kind"]
                if kind == "data":
                    asm.write(
                        f"\n; data region start=0x{region['start']:x} "
                        f"end=0x{region['end']:x} size=0x{region['end'] - region['start']:x}\n"
                    )
                    continue
                if kind == "unknown":
                    errors.append({"segment": segment, "error": "unsupported machine"})
                    continue
                bits = {"arm64": "64", "arm": "32", "thumb": "16"}[kind]
                asm.write(
                    f"\n; region {kind} start=0x{region['start']:x} "
                    f"end=0x{region['end']:x} size=0x{region['end'] - region['start']:x}\n"
                )
                for chunk_start in range(region["start"], region["end"], chunk_size):
                    chunk_end = min(chunk_start + chunk_size, region["end"])
                    file_offset = segment["offset"] + (chunk_start - segment["vaddr"])
                    chunk = raw[file_offset : file_offset + (chunk_end - chunk_start)]
                    if not chunk:
                        continue
                    with tempfile.NamedTemporaryFile(delete=False, suffix=".bin") as tmp:
                        tmp.write(chunk)
                        tmp_path = Path(tmp.name)
                    try:
                        command = [
                            str(rasm2),
                            "-a",
                            "arm",
                            "-b",
                            bits,
                            "-B",
                            "-D",
                            "-f",
                            str(tmp_path),
                            "-l",
                            str(len(chunk)),
                            "-s",
                            str(chunk_start),
                        ]
                        completed = subprocess.run(
                            command,
                            text=True,
                            stdout=asm,
                            stderr=subprocess.PIPE,
                            errors="replace",
                        )
                        asm.flush()
                        if completed.returncode != 0:
                            errors.append(
                                {
                                    "segment": segment,
                                    "region": region,
                                    "chunk_start": chunk_start,
                                    "returncode": completed.returncode,
                                    "stderr": completed.stderr,
                                }
                            )
                    finally:
                        tmp_path.unlink(missing_ok=True)
    return {"asm": asm_path.as_posix(), "errors": errors}


def export_one(
    so_path: Path,
    output_root: Path,
    rabin2: Path,
    rasm2: Path,
    chunk_size: int,
    arm_default: str,
) -> dict:
    abi = so_path.parent.name
    out_dir = output_root / abi
    out_dir.mkdir(parents=True, exist_ok=True)
    segments = executable_segments(so_path)
    rabin = export_with_rabin2(rabin2, so_path, out_dir)
    disasm = export_disasm(rasm2, so_path, out_dir, segments, chunk_size, arm_default)
    return {
        "input": so_path.as_posix(),
        "abi": abi,
        "size": so_path.stat().st_size,
        "segments": segments,
        "rabin2": rabin,
        "disasm": disasm,
    }


def main() -> int:
    args = parse_args()
    root = args.root.resolve()
    input_root = (args.input or (root / "decrypted_full_apk" / "lib")).resolve()
    output_root = (args.output or (root / "native_radare2")).resolve()
    output_root.mkdir(parents=True, exist_ok=True)

    rabin2 = args.r2_bin / "rabin2.exe"
    radare2 = args.r2_bin / "radare2.exe"
    rasm2 = args.r2_bin / "rasm2.exe"
    if not rabin2.exists():
        raise FileNotFoundError(rabin2)
    if not radare2.exists():
        raise FileNotFoundError(radare2)
    if not rasm2.exists():
        raise FileNotFoundError(rasm2)

    libs = sorted(input_root.rglob("*.so"))
    results = []
    failures = []
    for index, so_path in enumerate(libs, start=1):
        print(f"[{index}/{len(libs)}] {so_path}", flush=True)
        try:
            results.append(
                export_one(
                    so_path,
                    output_root,
                    rabin2,
                    rasm2,
                    args.chunk_size,
                    args.arm_default,
                )
            )
        except Exception as exc:  # Keep independent libs moving.
            failures.append({"input": so_path.as_posix(), "error": repr(exc)})
            print(f"  failed: {exc!r}", flush=True)

    manifest = {
        "tool": "radare2",
        "radare2": radare2.as_posix(),
        "rabin2": rabin2.as_posix(),
        "rasm2": rasm2.as_posix(),
        "chunk_size": args.chunk_size,
        "arm_default": args.arm_default,
        "input_root": input_root.as_posix(),
        "output_root": output_root.as_posix(),
        "library_count": len(results),
        "failure_count": len(failures),
        "libraries": results,
        "failures": failures,
    }
    manifest_path = output_root / "RADARE2_NATIVE_MANIFEST.json"
    manifest_path.write_text(json.dumps(manifest, ensure_ascii=False, indent=2), "utf-8")
    print(f"Wrote {manifest_path}", flush=True)
    print(f"Libraries exported: {len(results)}", flush=True)
    print(f"Failures: {len(failures)}", flush=True)
    return 0 if not failures else 1


if __name__ == "__main__":
    raise SystemExit(main())
