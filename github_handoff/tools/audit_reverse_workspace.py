#!/usr/bin/env python3
"""Audit the decrypted/decompiled APK workspace."""

from __future__ import annotations

import argparse
import hashlib
import json
from collections import Counter
from pathlib import Path


BGT1_MAGIC = b"BGT1"
JADX_ERROR_MARKERS = (
    "JADX ERROR",
    "Method dump skipped",
    "Code decompiled incorrectly",
    "Failed to decode insn",
)


def count_files(root: Path) -> int:
    if not root.exists():
        return 0
    return sum(1 for path in root.rglob("*") if path.is_file())


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as handle:
        for chunk in iter(lambda: handle.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def find_bgt1(root: Path) -> list[str]:
    hits: list[str] = []
    if not root.exists():
        return hits
    for path in root.rglob("*"):
        if not path.is_file():
            continue
        try:
            with path.open("rb") as handle:
                if handle.read(4) == BGT1_MAGIC:
                    hits.append(path.as_posix())
        except OSError:
            hits.append(f"{path.as_posix()} <read-error>")
    return hits


def extension_counts(root: Path) -> dict[str, int]:
    counts: Counter[str] = Counter()
    if root.exists():
        for path in root.rglob("*"):
            if path.is_file():
                counts[path.suffix.lower() or "<none>"] += 1
    return dict(sorted(counts.items()))


def jadx_error_files(root: Path) -> list[str]:
    source_root = root / "jadx" / "sources"
    errors: list[str] = []
    if not source_root.exists():
        return errors
    for path in source_root.rglob("*.java"):
        try:
            text = path.read_text("utf-8", errors="ignore")
        except OSError:
            continue
        if any(marker in text for marker in JADX_ERROR_MARKERS):
            errors.append(path.relative_to(root).as_posix())
    return errors


def smali_dirs(root: Path) -> dict[str, int]:
    apktool = root / "apktool"
    result: dict[str, int] = {}
    if not apktool.exists():
        return result
    for path in sorted(apktool.iterdir()):
        if path.is_dir() and path.name.startswith("smali"):
            result[path.name] = count_files(path)
    return result


def load_json(path: Path) -> dict:
    if not path.exists():
        return {}
    return json.loads(path.read_text("utf-8"))


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=Path.cwd())
    parser.add_argument(
        "--output",
        type=Path,
        default=None,
        help="Output JSON path, default: <root>/REVERSE_AUDIT.json",
    )
    args = parser.parse_args()

    root = args.root.resolve()
    output = args.output or (root / "REVERSE_AUDIT.json")
    manifest = load_json(root / "DECOMPILE_MANIFEST.json")

    dex_files = sorted((root / "decrypted_full_apk").glob("classes*.dex"))
    native_libs = sorted((root / "decrypted_full_apk" / "lib").rglob("*.so"))
    jadx_errors = jadx_error_files(root)
    bgt1_hits = {
        "decrypted_full_apk": find_bgt1(root / "decrypted_full_apk"),
        "apktool_assets": find_bgt1(root / "apktool" / "assets"),
        "jadx_resource_assets": find_bgt1(root / "jadx" / "resources" / "assets"),
    }

    input_apk = Path(manifest.get("input_apk", ""))
    input_apk_info = None
    if input_apk.exists():
        input_sha256 = sha256(input_apk)
        input_apk_info = {
            "path": str(input_apk),
            "size": input_apk.stat().st_size,
            "sha256": input_sha256,
            "matches_manifest_sha256": input_sha256 == manifest.get("input_apk_sha256"),
        }

    audit = {
        "repo_root": str(root),
        "input_apk": input_apk_info,
        "decompile_manifest_present": bool(manifest),
        "resource_key": manifest.get("decryption", {}).get("resource_key"),
        "counts": {
            "decrypted_full_apk_files": count_files(root / "decrypted_full_apk"),
            "apktool_files": count_files(root / "apktool"),
            "jadx_files": count_files(root / "jadx"),
            "dex_files": len(dex_files),
            "native_libs": len(native_libs),
            "jadx_java_files": count_files(root / "jadx" / "sources"),
        },
        "smali_dirs": smali_dirs(root),
        "dex_files": [path.relative_to(root).as_posix() for path in dex_files],
        "native_libs": [path.relative_to(root).as_posix() for path in native_libs],
        "remaining_bgt1": bgt1_hits,
        "remaining_bgt1_total": sum(len(paths) for paths in bgt1_hits.values()),
        "jadx_error_file_count": len(jadx_errors),
        "jadx_error_files_sample": jadx_errors[:100],
        "extension_counts": {
            "decrypted_full_apk": extension_counts(root / "decrypted_full_apk"),
            "apktool_assets": extension_counts(root / "apktool" / "assets"),
        },
    }

    output.write_text(json.dumps(audit, ensure_ascii=False, indent=2), "utf-8")

    print(f"Wrote {output}")
    print(f"Remaining BGT1 files: {audit['remaining_bgt1_total']}")
    print(f"DEX files: {len(dex_files)}")
    print(f"Native libs: {len(native_libs)}")
    print(f"JADX Java files with decompiler warnings/errors: {len(jadx_errors)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
