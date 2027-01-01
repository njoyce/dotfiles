#!/usr/bin/env python3
"""Symlink entries from SOURCE_DIR into DEST_DIR.

Safe to run more than once. A destination that already resolves to the
source is left in place. Any other existing destination is left unchanged
and the script exits with status 1.
"""

from __future__ import annotations

import os
import sys

SKIP_NAMES = {".DS_Store", ".git", "Thumbs.db"}


def usage() -> int:
    sys.stderr.write("usage: link-files.py SOURCE_DIR DEST_DIR\n")
    return 2


def entries(source_dir: str):
    for name in sorted(os.listdir(source_dir)):
        if name in SKIP_NAMES:
            continue
        yield name


def resolved_link_target(dest_path: str) -> str:
    link_dest = os.readlink(dest_path)
    if os.path.isabs(link_dest):
        return os.path.normpath(link_dest)
    return os.path.normpath(os.path.join(os.path.dirname(dest_path), link_dest))


def same_path(left: str, right: str) -> bool:
    left_norm = os.path.normpath(left)
    right_norm = os.path.normpath(right)
    if left_norm == right_norm:
        return True
    try:
        if os.path.exists(left_norm) and os.path.exists(right_norm):
            return os.path.samefile(left_norm, right_norm)
    except OSError:
        pass
    try:
        return os.path.realpath(left_norm) == os.path.realpath(right_norm)
    except OSError:
        return False


def already_linked(dest_path: str, source_path: str) -> bool:
    return os.path.islink(dest_path) and same_path(
        resolved_link_target(dest_path), source_path
    )


def conflict_message(dest_path: str, source_path: str, name: str) -> str | None:
    if not os.path.lexists(dest_path):
        return None
    if already_linked(dest_path, source_path):
        return None
    if os.path.islink(dest_path):
        return f"{dest_path} does not link to dotfiles {name!r} - not overwriting"
    return f"{dest_path} already exists - not overwriting"


def ensure_link(source_path: str, dest_path: str, name: str) -> bool:
    message = conflict_message(dest_path, source_path, name)
    if message:
        sys.stderr.write(message + "\n")
        return False
    if already_linked(dest_path, source_path):
        return True
    try:
        os.symlink(source_path, dest_path)
    except FileExistsError:
        message = conflict_message(dest_path, source_path, name)
        if message:
            sys.stderr.write(message + "\n")
            return False
        if not already_linked(dest_path, source_path):
            sys.stderr.write(f"{dest_path} already exists - not overwriting\n")
            return False
    except OSError as exc:
        sys.stderr.write(f"{dest_path}: {exc}\n")
        return False
    return True


def main() -> int:
    if len(sys.argv) != 3:
        return usage()

    source_dir = os.path.abspath(os.path.expanduser(sys.argv[1]))
    dest_dir = os.path.abspath(os.path.expanduser(sys.argv[2]))

    if not os.path.isdir(source_dir):
        sys.stderr.write(f"{source_dir} is not a directory\n")
        return 1
    if not os.path.isdir(dest_dir):
        sys.stderr.write(f"{dest_dir} is not a directory\n")
        return 1

    names = list(entries(source_dir))

    for name in names:
        source_path = os.path.join(source_dir, name)
        dest_path = os.path.join(dest_dir, name)
        message = conflict_message(dest_path, source_path, name)
        if message:
            sys.stderr.write(message + "\n")
            return 1

    for name in names:
        source_path = os.path.join(source_dir, name)
        dest_path = os.path.join(dest_dir, name)
        if not ensure_link(source_path, dest_path, name):
            return 1

    return 0


if __name__ == "__main__":
    sys.exit(main())
