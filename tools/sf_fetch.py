# /// script
# requires-python = ">=3.12"
# dependencies = ["certifi"]
# ///
"""Download the original volumes from the site and unpack them into original/.

Usage:
    uv run tools/sf_fetch.py            # volumes not present yet
    uv run tools/sf_fetch.py --force    # replace existing ones too

The translation in work/ was made from one particular build of each
volume, so every archive is checked against the SHA-256 below.  A mismatch
means the site has published a newer edition; the translation has to be
brought up to date (re-extract with sf_extract.py, retranslate what changed
and update the hashes) before the books can be built from it.
"""

import hashlib
import shutil
import ssl
import sys
import tarfile
import tempfile
import urllib.request
from pathlib import Path

import certifi

from sfko.common import ORIGINAL_DIR, ROOT_DIR, VOLUMES, site_chapter_url

FORCE_FLAG = "--force"
CHUNK_BYTES = 1 << 16
# Archives of the edition built 2026-08-24, from which work/ was translated.
ARCHIVE_SHA256 = {
    "lf": "7fbb368a6c3edc48a1c9dbcbf27fc4cd6fda8ea13f6d429f40ae7a95f8a003b2",
    "plf": "40d9f38757dd7b22ab54a867f684d4f22b18c7c5829334e5917d1158d1d318d0",
    "vfa": "f03296c763d78aa5bc18a545d848d398292575e5c8af4b5aa94dc25709e169b8",
    "qc": "4c8a15671c78f3bdb1d295d1b0594feaaf69dad33c60a6f97d7017796e9a6e4b",
    "vc": "c130927705a40b140663c8db530052c5ffba77abf5abbfa2461cd5687525ef22",
    "slf": "fbad32324b8e8f589aa78a5da68b5473ecb1916fc305f0cddac4f90eed2c6ea7",
    "secf": "5887aec218c7ffb86c3f79655f9c8f7692b97aa72c7fdb087019b1cfffa97f00",
}
# macOS tar stores extended attributes as "._name" entries.  macOS itself
# folds them back into the files; everywhere else they would turn up as
# bogus "._Basics.html" chapters, so they are skipped.
APPLE_DOUBLE_PREFIX = "._"


class ArchiveMismatch(Exception):
    """The site serves a different build than the one translated."""


def member_filter(
    member: tarfile.TarInfo, path: str
) -> tarfile.TarInfo | None:
    if Path(member.name).name.startswith(APPLE_DOUBLE_PREFIX):
        return None
    return tarfile.data_filter(member, path)


def download(url: str, destination: Path) -> str:
    """Save ``url`` to ``destination`` and return its SHA-256."""
    digest = hashlib.sha256()
    # A bundled CA list, since uv-managed Pythons may not see the system's.
    context = ssl.create_default_context(cafile=certifi.where())
    with (
        urllib.request.urlopen(url, context=context) as response,
        destination.open("wb") as out,
    ):
        while chunk := response.read(CHUNK_BYTES):
            digest.update(chunk)
            out.write(chunk)
    return digest.hexdigest()


def fetch(volume: str, force: bool) -> str:
    target = ORIGINAL_DIR / volume
    if target.exists() and not force:
        return "skipped (already present)"
    url = site_chapter_url(volume, f"{volume}.tgz")
    ORIGINAL_DIR.mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(dir=ORIGINAL_DIR) as scratch:
        archive_path = Path(scratch) / f"{volume}.tgz"
        actual = download(url, archive_path)
        if actual != ARCHIVE_SHA256[volume]:
            raise ArchiveMismatch(
                f"{url} 의 SHA-256 이 번역한 판과 다릅니다.\n"
                f"  기대값: {ARCHIVE_SHA256[volume]}\n  실제값: {actual}\n"
                "원문이 새 판으로 바뀐 것 같습니다. 번역을 새 판에 맞춘 뒤 "
                "tools/sf_fetch.py 의 해시를 갱신하세요."
            )
        unpacked = Path(scratch) / "unpacked"
        with tarfile.open(archive_path) as archive:
            archive.extractall(unpacked, filter=member_filter)
        if target.exists():
            shutil.rmtree(target)
        (unpacked / volume).rename(target)
    return "downloaded and unpacked"


def main(argv: list[str]) -> int:
    force = FORCE_FLAG in argv
    try:
        for volume in VOLUMES:
            status = fetch(volume.key, force)
            path = (ORIGINAL_DIR / volume.key).relative_to(ROOT_DIR)
            print(f"{path}: {status}")
    except ArchiveMismatch as error:
        print(f"FAILED: {error}")
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
