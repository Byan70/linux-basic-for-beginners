#!/usr/bin/env bash
# Extract common archive formats into a chosen destination directory.
set -euo pipefail

if [[ $# -lt 1 || $# -gt 2 ]]; then
  echo "Usage: $0 <archive-file> [destination-directory]"
  exit 1
fi

archive="$1"
destination="${2:-.}"

if [[ ! -f "$archive" ]]; then
  echo "Error: archive '$archive' was not found."
  exit 1
fi

mkdir -p "$destination"

case "$archive" in
  *.tar.gz|*.tgz) tar -xzvf "$archive" -C "$destination" ;;
  *.tar.bz2|*.tbz2) tar -xjvf "$archive" -C "$destination" ;;
  *.tar) tar -xvf "$archive" -C "$destination" ;;
  *.gz) gunzip -k "$archive" ;;
  *.zip) unzip "$archive" -d "$destination" ;;
  *)
    echo "Unsupported format. Try .tar.gz, .tgz, .tar.bz2, .tbz2, .tar, .gz, or .zip."
    exit 1
    ;;
esac

echo "Extraction finished. Destination: $destination"
