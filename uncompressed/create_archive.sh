#!/usr/bin/env bash
# Create a compressed .tar.gz archive of a file or directory.
set -euo pipefail

if [[ $# -lt 1 || $# -gt 2 ]]; then
  echo "Usage: $0 <file-or-directory> [archive-name.tar.gz]"
  exit 1
fi

source_path="$1"
archive_name="${2:-$(basename "$source_path").tar.gz}"

if [[ ! -e "$source_path" ]]; then
  echo "Error: '$source_path' does not exist."
  exit 1
fi

tar -czvf "$archive_name" -C "$(dirname "$source_path")" "$(basename "$source_path")"
echo "Created archive: $archive_name"
