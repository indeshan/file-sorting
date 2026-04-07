#!/usr/bin/bash

# Get all file names and store it in varible
FILE_N=$(ls "fl/")
echo $FILE_N
mkdir -p sorted

# Loop through file name array and move file to respective folder based on extention
for FILEN in $FILE_N; do
	EXTENSION=$(echo "$FILEN" | sed 's/^.*\.//')
	echo $FILEN
	echo $EXTENSION
	mkdir -p "sorted/$EXTENSION"
	mv "fl/$FILEN" "sorted/$EXTENSION"
done

# Print Completion message

echo "All files are moved to respective directories"

