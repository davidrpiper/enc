#!/bin/bash

# Check if correct number of arguments provided
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <input_file> <output_file>"
    echo "Example: $0 secret.txt secret.txt.enc"
    exit 1
fi

INPUT_FILE="$1"
OUTPUT_FILE="$2"

# Check if input file exists
if [ ! -f "$INPUT_FILE" ]; then
    echo "Error: Input file '$INPUT_FILE' not found"
    exit 1
fi

# Prompt for password
echo -n "Enter encryption password: "
read -s PASSWORD
echo
echo -n "Confirm encryption password: "
read -s PASSWORD_CONFIRM
echo

# Check if passwords match
if [ "$PASSWORD" != "$PASSWORD_CONFIRM" ]; then
    echo "Error: Passwords do not match"
    exit 1
fi

# Encrypt the file using AES-256-CBC
openssl enc -aes-256-cbc -salt -pbkdf2 -in "$INPUT_FILE" -out "$OUTPUT_FILE" -pass pass:"$PASSWORD"

if [ $? -eq 0 ]; then
    echo "Successfully encrypted '$INPUT_FILE' to '$OUTPUT_FILE'"
else
    echo "Error: Encryption failed"
    exit 1
fi