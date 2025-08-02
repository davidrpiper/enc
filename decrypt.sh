#!/bin/bash

# Check if correct number of arguments provided
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <encrypted_file> <output_file>"
    echo "Example: $0 secret.txt.enc secret.txt"
    exit 1
fi

ENCRYPTED_FILE="$1"
OUTPUT_FILE="$2"

# Check if encrypted file exists
if [ ! -f "$ENCRYPTED_FILE" ]; then
    echo "Error: Encrypted file '$ENCRYPTED_FILE' not found"
    exit 1
fi

# Prompt for password
echo -n "Enter decryption password: "
read -s PASSWORD
echo

# Decrypt the file using AES-256-CBC
openssl enc -aes-256-cbc -d -pbkdf2 -in "$ENCRYPTED_FILE" -out "$OUTPUT_FILE" -pass pass:"$PASSWORD" 2>/dev/null

if [ $? -eq 0 ]; then
    echo "Successfully decrypted '$ENCRYPTED_FILE' to '$OUTPUT_FILE'"
else
    echo "Error: Decryption failed. Wrong password or corrupted file."
    # Remove the output file if decryption failed
    rm -f "$OUTPUT_FILE"
    exit 1
fi