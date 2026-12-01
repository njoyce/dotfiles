#!/usr/bin/env python3

import os
import sys


def get_source_directory():
    return os.path.abspath(os.path.expanduser(sys.argv[1]))


def get_dest_directory():
    return os.path.abspath(os.path.expanduser(sys.argv[2]))


SKIP_NAMES = {".DS_Store", ".git", "Thumbs.db"}


def entries(source_dir):
    for file_path in sorted(os.listdir(source_dir)):
        if file_path in SKIP_NAMES:
            continue
        yield file_path


def main():
    source_dir = get_source_directory()
    dest_dir = get_dest_directory()

    for file_path in entries(source_dir):
        source_path = os.path.join(source_dir, file_path)
        dest_path = os.path.join(dest_dir, file_path)

        if os.path.exists(dest_path):
            if not os.path.islink(dest_path):
                sys.stderr.write(f"{dest_path} already exists - not overwriting\n")
                return 1

        if os.path.islink(dest_path):
            link_dest = os.readlink(dest_path)

            if link_dest != source_path:
                sys.stderr.write(
                    f"{dest_path} does not link to dotfiles {file_path!r} - not overwriting\n"
                )
                return 1

    for file_path in entries(source_dir):
        source_path = os.path.join(source_dir, file_path)
        dest_path = os.path.join(dest_dir, file_path)

        if not os.path.islink(dest_path):
            os.symlink(source_path, dest_path)


if __name__ == "__main__":
    sys.exit(main() or 0)
