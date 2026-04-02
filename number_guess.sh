#! /bin/bash
# Number Guessing Game

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

# Prompt user for username
echo "Enter your username:"
read USERNAME

# Create and get username from database
USER_ID=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME';")
echo USER_ID = $USER_ID
if [[ -z $USER_ID ]]
then

  # Display
  echo "Welcome, $USERNAME! It looks like this is your first time here."

  # Create user
  RESULT=$($PSQL "INSERT INTO users(username) VALUES('$USERNAME');")

else

  RESULT=$($PSQL "SELECT username, COUNT(game_id) AS games_played, MIN(number_of_guesses) AS best_game FROM users INNER JOIN games USING(user_id) WHERE username='$USERNAME' GROUP BY username;")

  echo $RESULT | 
  while IFS="|" read USER GAMES_PLAYED BEST_GAME
  do
    echo "Welcome back, $USER! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
  done

fi

# Get user's guess
echo -e "Guess the secret number between 1 and 1000:"
read GUESS

while [[ ! $GUESS =~ ^[0-9]+$ ]]
do
    echo -e "That is not an integer, guess again:\n"
    read GUESS
done

# Generate a random number between 1-1000
SECRET_NUMBER=$(( $RANDOM % 1000 + 1 ))

# User guess number and display guess result
NUMBER_GUESSES=1
while [[ $GUESS != $SECRET_NUMBER ]]
do

  if [[ $GUESS > $SECRET_NUMBER ]]
  then
    echo -e "It's lower than that, guess again:"
    read GUESS

    while [[ ! $GUESS =~ ^[0-9]+$ ]]
    do
      echo -e "That is not an integer, guess again:"
      read GUESS
    done

  elif [[ $GUESS < $SECRET_NUMBER ]]
  then
    echo -e "It's higher than that, guess again:"
    read GUESS

    while [[ ! $GUESS =~ ^[0-9]+$ ]]
    do
      echo -e "That is not an integer, guess again:"
      read GUESS
    done
  fi

  (( NUMBER_GUESSES++ ))

done

# Store game data
USER_ID=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME';")
RESULT=$($PSQL "INSERT INTO games(user_id, number_of_guesses, secret_number) VALUES($USER_ID, $NUMBER_GUESSES, $SECRET_NUMBER);")

# Display the number of guesses and the secret number
echo -e "You guessed it in $NUMBER_GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"
