#!/bin/bash

SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))

echo "Enter your username:"
read USERNAME

USER_ID=$(psql -qAt -U freecodecamp -d number_guess -c "SELECT user_id FROM users WHERE username = '$USERNAME'")

if [[ -z $USER_ID ]]
then
  USER_ID=$(psql -qAt -U freecodecamp -d number_guess -c "INSERT INTO users(username) VALUES('$USERNAME') RETURNING user_id")

  echo "Welcome, $USERNAME! It looks like this is your first time here."
else
  USER_INFO=$(psql -qAt -U freecodecamp -d number_guess -F '|' -c "SELECT COUNT(*), MIN(number_of_guesses) FROM games WHERE user_id = $USER_ID")

  IFS='|' read -r GAMES_PLAYED BEST_GAME <<< "$USER_INFO"

  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

echo "Guess the secret number between 1 and 1000:"

NUMBER_OF_GUESSES=0

while true
do
  read GUESS

  if [[ ! $GUESS =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
  else
    GUESS=$((10#$GUESS))
    NUMBER_OF_GUESSES=$((NUMBER_OF_GUESSES + 1))

    if [[ $GUESS -lt $SECRET_NUMBER ]]
    then
      echo "It's higher than that, guess again:"
    elif [[ $GUESS -gt $SECRET_NUMBER ]]
    then
      echo "It's lower than that, guess again:"
    else
      break
    fi
  fi
done

echo "You guessed it in $NUMBER_OF_GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"

psql -q -U freecodecamp -d number_guess -c "INSERT INTO games(user_id, number_of_guesses) VALUES($USER_ID, $NUMBER_OF_GUESSES)" > /dev/null

psql -q -U freecodecamp -d number_guess -c "UPDATE users SET games_played = games_played + 1, best_game = CASE WHEN best_game IS NULL OR $NUMBER_OF_GUESSES < best_game THEN $NUMBER_OF_GUESSES ELSE best_game END WHERE user_id = $USER_ID" > /dev/null
