#!/bin/bash

# This script takes an archive or compressed file and a hash file as input.
# It decompresses/extracts the archive based on its extension. 
# It then hashes the extracted file and checks whether the result equals the hash file.

ARCHIVE=$1
FILE="${ARCHIVE%.*}"
HASH=$2

if [[ ! -f $ARCHIVE ]]; then
    echo "ERROR: archive does not exist: $ARCHIVE"
    exit 1
fi

if [[ ! -f $HASH ]]; then
    echo "ERROR: hash does not exist: $HASH"
    #exit 1
fi

# this checks to see which of the decompression methods u chose to coincide with the method you used to compress the file
#thus if none from the array is typed in, it gives u the error for invalid format.
if [[ "$ARCHIVE" == *.gz ]]; then
    echo "decompressing with gzip"
    gunzip "$ARCHIVE"
elif [[ "$ARCHIVE" == *.xz ]]; then
    echo "decompressing with xz"
    unxz "$ARCHIVE"
elif [[ "$ARCHIVE" == *.bz2 ]]; then
    echo "decompressing with bzip2"
    bunzip2 "$ARCHIVE"
elif [[ "$ARCHIVE" == *.zip ]]; then
    echo "decompressing with zip"
    unzip -o "$ARCHIVE"
elif [[ "$ARCHIVE" == *.tar ]]; then
    echo "decompressing with tar"
    tar -xf "$ARCHIVE"
else
    echo "ERROR: invalid archive format: $ARCHIVE"
    exit 1
fi

# this caluclates the extracted file's MD5hash to verify it succesfully
echo "checking MD5 hash of $FILE"
md5sum -c "$HASH"