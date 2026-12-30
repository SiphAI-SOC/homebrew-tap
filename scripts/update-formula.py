#!/usr/bin/env python3
"""Deterministically update a Homebrew formula from GitHub Release SHA256SUMS.txt."""

from __future__ import annotations

import argparse
import re
import sys
import urllib.request
from pathlib import Path

FORMULAS: dict[str, dict[str, str]] = {
    "atomic-installer": {
        "repo": "SiphAI-SOC/atomic-installer",
        "darwin_arm64": "atomic-installer-v{version}-aarch64-apple-darwin.tar.gz",
        "linux_x86_64": "atomic-installer-v{version}-x86_64-unknown-linux-gnu.tar.gz",
        "linux_arm64": "atomic-installer-v{version}-aarch64-unknown-linux-gnu.tar.gz",
    },
    "log-streamer": {
        "repo": "SiphAI-SOC/log-streamer",
        "darwin_arm64": "log-streamer-v{version}-macos-arm64.tar.gz",
        "linux_x86_64": "log-streamer-v{version}-linux-x86_64.tar.gz",
        "linux_arm64": "log-streamer-v{version}-linux-arm64.tar.gz",
    },
}


def fetch_checksums(repo: str, version: str) -> dict[str, str]:
    url = f"https://github.com/{repo}/releases/download/v{version}/SHA256SUMS.txt"
    req = urllib.request.Request(url, headers={"User-Agent": "SiphAI-SOC-homebrew-tap-updater"})
    with urllib.request.urlopen(req, timeout=30) as resp:
        text = resp.read().decode("utf-8")

    checksums: dict[str, str] = {}
    for line in text.splitlines():
        line = line.strip()
        if not line:
            continue
        parts = line.split()
        if len(parts) != 2:
            continue
        digest, filename = parts
        filename = filename.lstrip("*")
        if re.fullmatch(r"[0-9a-f]{64}", digest):
            checksums[filename] = digest
    return checksums


def update_formula_file(formula: str, version: str, checksums: dict[str, str], root: Path) -> None:
    cfg = FORMULAS[formula]
    formula_path = root / "Formula" / f"{formula}.rb"
    if not formula_path.exists():
        raise SystemExit(f"Formula file not found: {formula_path}")

    resolved: dict[str, str] = {}
    for key in ("darwin_arm64", "linux_x86_64", "linux_arm64"):
        asset = cfg[key].format(version=version)
        if asset not in checksums:
            raise SystemExit(f"Missing checksum for {asset} in SHA256SUMS.txt")
        resolved[key] = checksums[asset]

    content = formula_path.read_text(encoding="utf-8")

    new_content, count = re.subn(
        r'^(\s*version\s+)"[^"]+"',
        rf'\1"{version}"',
        content,
        count=1,
        flags=re.MULTILINE,
    )
    if count != 1:
        raise SystemExit(f"Could not update version line in {formula_path}")

    for key in ("darwin_arm64", "linux_x86_64", "linux_arm64"):
        suffix = cfg[key].split("{version}-", 1)[1]
        pattern = re.compile(
            rf'(url\s+"[^"]*{re.escape(suffix)}"\s*\n\s*sha256\s+)"[0-9a-f]{{64}}"',
            re.MULTILINE,
        )
        new_content, replaced = pattern.subn(rf'\1"{resolved[key]}"', new_content, count=1)
        if replaced != 1:
            raise SystemExit(f"Could not update sha256 block for {suffix} in {formula_path}")

    formula_path.write_text(new_content, encoding="utf-8")
    print(f"Updated {formula_path} to v{version}")


def main() -> int:
    parser = argparse.ArgumentParser(description="Update a SiphAI-SOC Homebrew formula.")
    parser.add_argument("--formula", required=True, choices=sorted(FORMULAS.keys()))
    parser.add_argument("--version", required=True, help="Release version (with or without leading 'v')")
    args = parser.parse_args()

    version = args.version.lstrip("v")
    if not re.fullmatch(r"\d+\.\d+\.\d+(?:[-+][0-9A-Za-z.-]+)?", version):
        raise SystemExit(f"Invalid semantic version: {args.version}")

    repo = FORMULAS[args.formula]["repo"]
    checksums = fetch_checksums(repo, version)
    root = Path(__file__).resolve().parent.parent
    update_formula_file(args.formula, version, checksums, root)
    return 0


if __name__ == "__main__":
    sys.exit(main())
