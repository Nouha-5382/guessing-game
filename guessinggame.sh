#!/bin/bash

# Function to count files
count_files() {
    ls -l | grep "^-" | wc -l
}

# Store the number of files
number_of_files=$(count_files)

echo "Welcome to the Guessing Game!"
echo "Guess the number of files in this directory."

while true
do
    echo -n "Enter your guess: "
    read guess

    if [ "$guess" -lt "$number_of_files" ]
    then
        echo "Your guess is too low. Try again!"

    elif [ "$guess" -gt "$number_of_files" ]
    then
        echo "Your guess is too high. Try again!"

    else
        echo "Congratulations! You guessed correctly!"
        break
    fi
done

