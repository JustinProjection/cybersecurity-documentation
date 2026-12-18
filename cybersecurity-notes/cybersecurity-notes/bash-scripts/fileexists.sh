#!/bin/bash
# fileexists.sh (version 2): checks if the file or folder given as the first argument exists
# Concepts practiced: $1 (argument), -z (empty check), -f (file check), -d (folder check), exit 1, if / elif / else
# Usage: ./fileexists.sh <filename>

echo "| FILE FINDING EXISTANT |"
echo "| DATA LOGS |"

if [ -z "$1" ]; then
    echo "| REQUIRED FILENAME INPUTS              |"
    echo " Usage: ./fileexists.sh <filename>"
    exit 1
elif [ -f "$1" ]; then
    echo "FILE: $1 Exists (regular file)"
elif [ -d "$1" ]; then
    echo "FOLDER: $1 Exists (directory)"
else
    echo "FILE: $1 not found"
    exit 1
fi
