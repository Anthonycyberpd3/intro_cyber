#!/bin/bash

# This script takes a file and a compression type as input.
# The compression type must be GZIP, XZ, BZIP2, ZIP, or TAR.
# It computes an MD5 hash of the file, then compresses the file using the requested
# compression type.

FILE=$1
ARCHIVE=$FILE.tar
ZIP=$FILE.zip
HASH=$FILE.md5
COMPRESSION=$2

# checks if the og file exists or not
if [[ ! -f $FILE ]]; then
    echo "ERROR: file does not exist: $FILE"
    exit 1
fi

# Calculate & save the og md5 hash
echo "calculating MD5 hash of $FILE"
md5sum "$FILE" > "$HASH"

# choose requested compression method from the array by saying its name 
# e.g: being "/bin/bash compress.sh file.txt GZIP" to have the file formatted within gzip paramaters 
if [[ "$COMPRESSION" == GZIP ]]; then
    echo "compressing with gzip"
    gzip -c "$FILE" > "$FILE.gz"
elif [[ "$COMPRESSION" == XZ ]]; then
    echo "compressing with xz"
    xz -c "$FILE" > "$FILE.xz"
elif [[ "$COMPRESSION" == BZIP2 ]]; then
    echo "compressing with bzip2"
    bzip2 -c "$FILE" > "$FILE.bz2"
elif [[ "$COMPRESSION" == ZIP ]]; then
    echo "compressing with zip"
    zip "$ZIP" "$FILE"
elif [[ "$COMPRESSION" == TAR ]]; then
    echo "compressing with tar"
    tar -czvf "$ARCHIVE" "$FILE"
else
    echo "ERROR: invalid compression format: $COMPRESSION"
    exit 1
fi
 # thing above checks to see if none were applied and to tell u practically "u messed up urself"
echo "compression donezo"