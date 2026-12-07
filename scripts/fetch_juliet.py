#!/usr/bin/env python3
"""Fetch and verify NIST SARD Juliet C/C++ 1.3."""

import argparse
import hashlib
from pathlib import Path
import shutil
from tempfile import TemporaryDirectory
from urllib.request import Request, urlopen
from zipfile import ZipFile


ARCHIVE_URL = (
    "https://samate.nist.gov/SARD/downloads/test-suites/"
    "2017-10-01-juliet-test-suite-for-c-cplusplus-v1-3.zip"
)
ARCHIVE_SHA256 = "ada9d7e1c323d283446df3f55bdee0d00bda1fed786785fe98764d58688f38eb"
DEFAULT_DESTINATION = Path("datasets/juliet-c-cpp-1.3")
MANIFEST = Path("C/manifest.xml")
CHECKSUM_FILE = Path(".archive-sha256")


def matches_archive(path):
    with path.open("rb") as source:
        return hashlib.file_digest(source, "sha256").hexdigest() == ARCHIVE_SHA256


def fetch(destination, local_archive):
    checkpoint = destination / CHECKSUM_FILE
    if destination.exists():
        if ((destination / MANIFEST).is_file() and checkpoint.is_file()
                and checkpoint.read_text().strip() == ARCHIVE_SHA256):
            return
        raise ValueError(f"destination already exists without a verified Juliet archive: {destination}")

    destination.parent.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(prefix=".juliet-", dir=destination.parent) as scratch:
        temporary = Path(scratch)
        archive = local_archive
        if archive is None:
            archive = temporary / "juliet.zip"
            request = Request(ARCHIVE_URL, headers={"User-Agent": "c-cpp-static-analysis-benchmarks/1.0"})
            with urlopen(request, timeout=60) as response, archive.open("wb") as output:
                shutil.copyfileobj(response, output)
        if not matches_archive(archive):
            raise ValueError("Juliet archive SHA-256 does not match the pinned NIST release")

        unpacked = temporary / "unpacked"
        with ZipFile(archive) as bundle:
            bundle.extractall(unpacked)
        if not (unpacked / MANIFEST).is_file():
            raise ValueError("the verified archive did not contain C/manifest.xml")
        (unpacked / CHECKSUM_FILE).write_text(f"{ARCHIVE_SHA256}\n")
        unpacked.rename(destination)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--destination", type=Path, default=DEFAULT_DESTINATION)
    parser.add_argument("--archive", type=Path, help="verify and extract an existing archive")
    args = parser.parse_args()
    try:
        fetch(args.destination, args.archive)
    except (OSError, ValueError) as exc:
        parser.exit(1, f"{exc}\n")
    print(args.destination / MANIFEST.parent)


if __name__ == "__main__":
    main()
