#!/bin/bash
# vote.sh: checks if a person is old enough to vote
# Concepts practiced: read, variables, if/else

ageAllowed=18

echo "Enter your name"
read name
echo "Enter your barangay"
read barangay
echo "Enter your age"
read voterAge

echo "NAME: $name"
echo "BARANGAY: $barangay"
echo "AGE: $voterAge"

if [ $voterAge -ge $ageAllowed ]
    then
        echo "CONGRATS!! You are eligible to vote."
    else
        echo "SORRY!! You are too young."
fi

# TODO: validate that the age is a number before comparing
