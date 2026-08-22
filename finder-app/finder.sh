#!/bin/sh
# Executable script to find matching text within files in a given directory
# Author: Ridamir

# 1. Check if both arguments are provided
if [ $# -lt 2 ]; then
    echo "Error: Missing arguments, expected 2 args: <filesdir> <searchstr>"
    exit 1
fi

filesdir=$1
searchstr=$2

# 2. Check if filesdir is a valid directory
if [ ! -d "$filesdir" ]; then
    echo "Error: Directory '$filesdir' does not exist"
    exit 1
fi

# 3. Count recursively total number of files in path
file_count=$(find "$filesdir" -type f | wc -l)

# 4. Count total number of matching lines
matching_lines=$(grep -r "$searchstr" "$filesdir" | wc -l)

# 5. Print output
echo "The number of files are ${file_count} and the number of matching lines are ${matching_lines}"