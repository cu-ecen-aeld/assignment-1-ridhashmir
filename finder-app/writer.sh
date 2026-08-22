#!/bin/sh
# Executable script to write a string into a specified file path
# Author: Ridamir

# 1. Check if both arguments are provided
if [ $# -lt 2 ]; then
	echo "Error: Missing arguments. Expected 2 args: <writefile> <writestr>"
	exit 1
fi

writefile=$1
writestr=$2

# 2. Extract and create the directory path if it does not exist
writedir=$(dirname "$writefile")
if ! mkdir -p "$writedir"; then
	echo "Error: Could not create directory path '$writedir'"
	exit 1
fi

# 3. Write content to the file
if ! echo "$writestr" > "$writefile"; then
	echo "Error: Could not write to file '$writefile'"
	exit 1
fi