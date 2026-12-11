#!/bin/bash
# hi.sh: practice with arrays

num=('one' 'two' 'three')

echo "firstVALUE: ${num[@]}"

# remove the item at index 1
unset 'num[1]'
echo "VALUE: ${num[@]}"

# set a new value at index 1
num[1]='2'

echo "newVALUE: ${num[@]}"
