#!/bin/bash

# Define the PSQL variable to connect to the database
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

# Check if no argument is passed
if [[ -z $1 ]]; then
  echo "Please provide an element as an argument."
  exit
fi

# Determine the condition based on the input format
if [[ $1 =~ ^[0-9]+$ ]]; then
  # If input is a number, assume it's atomic_number
  CONDITION="e.atomic_number = $1"
elif [[ $1 =~ ^[A-Z][a-z]?$ ]]; then
  # If input is a symbol (1 or 2 characters starting with uppercase)
  CONDITION="e.symbol = '$1'"
else
  # Otherwise, assume it's the full name
  CONDITION="e.name = '$1'"
fi

# Query to retrieve the element's data
RESULT=$($PSQL "SELECT e.atomic_number, e.name, e.symbol, t.type, p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius
FROM elements e
JOIN properties p ON e.atomic_number = p.atomic_number
JOIN types t ON p.type_id = t.type_id
WHERE $CONDITION;")

# If no result found
if [[ -z $RESULT ]]; then
  echo "I could not find that element in the database."
  exit
fi

# Parse and display the result
IFS="|" read -r ATOMIC_NUMBER NAME SYMBOL TYPE MASS MELT BOIL <<< "$RESULT"

echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."
# Script to retrieve element details from periodic_table
# Script to fetch element details from the periodic_table database
# chore: remove invalid element with atomic_number 1000 (handled in DB)
# test: this script correctly handles atomic number and symbol inputs# User login logic added
# Guessing loop logic added
# Input validation improvements
# User stats update logic
# Database schema setup:
# CREATE TABLE users (
#   user_id SERIAL PRIMARY KEY,
#   username VARCHAR(22) UNIQUE NOT NULL,
#   games_played INT DEFAULT 0,
#   best_game INT
# );

