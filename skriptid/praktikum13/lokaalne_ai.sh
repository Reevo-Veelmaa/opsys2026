#!/bin/sh

# Check if the directory path is provided as an argument
if [ -z "$1" ]; then
  echo "Usage: $0 <directory_path>"
  exit 1
fi

# Check if the directory exists
if [ ! -d "$1" ]; then
  echo "Error: The provided path does not exist."
  exit 1
fi

# Count the number of files in the directory
file_count=$(find "$1" -type f | wc -l)

# Print the number of files
echo "The directory contains $file_count files."
