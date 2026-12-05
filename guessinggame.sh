#!/bin/bash

# Guessing Game - count files in the current directory
# The player keeps guessing until the correct number is entered.

count_files() {
    find . -maxdepth 1 -type f | wc -l | tr -d ' '
}

play_game() {
    local actual_count
    local guess

    actual_count=$(count_files)
    echo "Welcome to the Guessing Game!"
    echo "How many files are in the current directory?"

    while true; do
        read -r -p "Your guess: " guess

        if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
            echo "Please enter a valid non-negative number."
        elif (( guess < actual_count )); then
            echo "Your estimate is too low. Try again."
        elif (( guess > actual_count )); then
            echo "Your estimate is too high. Try again."
        else
            echo "Congratulations! Your guess is correct."
            break
        fi
    done
}

play_game
