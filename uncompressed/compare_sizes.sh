#!/usr/bin/env bash
# Compare the size of a folder before and after creating a .tar.gz archive.
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 <directory>"
  exit 1
fi

folder="${1%/}"

if [[ ! -d "$folder" ]]; then
  echo "Error: '$folder' is not a directory."
  exit 1
fi

archive="${folder##*/}_$(date +%Y%m%d_%H%M%S).tar.gz"

original_size=$(du -sh "$folder" | awk '{print $1}')
tar -czf "$archive" -C "$(dirname "$folder")" "$(basename "$folder")"
archive_size=$(du -sh "$archive" | awk '{print $1}')

echo "Original directory size: $original_size"
echo "Compressed archive size: $archive_size"
echo "Archive created: $archive"
echo "Tip: compression results depend on the type of files being archived."
