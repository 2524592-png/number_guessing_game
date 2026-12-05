# Number Guessing Game

A Bash game that generates a random number between 1 and 1000.

Players can register with a username, guess the secret number, and save their game history in a PostgreSQL database.

The application tracks the number of games played and the best game.
## Database

The PostgreSQL database stores user information and game history.

Each user has a username, games played, and best game score.

## How to play

Run the script using:

./number_guess.sh
## Features tested

- Random number generation.
- New user registration.
- Returning user recognition.
- Game history storage.
- Best game tracking.
- Invalid input validation.
## Game history

The application saves every completed game in the PostgreSQL database, including the number of guesses used by each player.
