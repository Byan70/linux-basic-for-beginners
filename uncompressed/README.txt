Bash Compression and Archiving Practice
=======================================

Files:
1. create_archive.sh  - Creates a .tar.gz archive from a file or directory.
2. extract_archive.sh - Extracts common archive formats.
3. compare_sizes.sh  - Creates a .tar.gz archive and compares sizes.

Make scripts executable (already set in this package, but useful to know):
  chmod +x *.sh

Examples:
  ./create_archive.sh my_folder
  ./create_archive.sh notes.txt notes-backup.tar.gz
  ./extract_archive.sh backup.tar.gz extracted_files
  ./compare_sizes.sh my_folder

Run scripts only on files and directories you own or are authorized to use.
The scripts use standard Linux tools such as tar, gzip, du, awk, and unzip.
