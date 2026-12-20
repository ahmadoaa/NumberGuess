#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

START_GAME(){
  RANDOM_NUMBER=$((RANDOM % 1000 + 1))

  echo -e "\nGuess the secret number between 1 and 1000:"
    
  USER_GUESS=0 
  NUMBER_OF_GUESSES=0

  while [ $USER_GUESS -ne $RANDOM_NUMBER ]
  do
    read USER_GUESS
    (( NUMBER_OF_GUESSES+=1 ))

    if [[ $USER_GUESS -ne $RANDOM_NUMBER ]]
    then
      if [[ $USER_GUESS =~ ^-?[0-9]+$ ]]
      then
        if [[ $USER_GUESS -gt $RANDOM_NUMBER ]]
        then
          echo -e "\nIt's lower than that, guess again:"
        else
          echo -e "\nIt's higher than that, guess again:"
        fi
      else
        echo -e "\nThat is not an integer, guess again:"
      fi  
    fi
  done

  RESULT=$($PSQL "insert into games(user_id, number_of_guesses) values($1, $NUMBER_OF_GUESSES)")
  echo -e "\nYou guessed it in $NUMBER_OF_GUESSES tries. The secret number was $RANDOM_NUMBER. Nice job!\n"
}

echo "Enter your username:"
read USER_NAME

USER_ID=$($PSQL "select user_id from users where user_name='$USER_NAME' limit 1;")
if [[ -z $USER_ID ]]
then
  # create user
  echo -e "\nWelcome, $USER_NAME! It looks like this is your first time here."
  
  USER_ID=$($PSQL "insert into users(user_name) values('$USER_NAME') returning user_id;")
  if [[ -z $USER_ID ]]
  then
    # fatal error
    echo -e "\nUnable to create user, please visit us later!"
    return;
  fi
else 
  # print message for recurring customer
  GAMES_PLAYED=$($PSQL "select count(*) from games where user_id=$USER_ID")
  BEST_GUESS=$($PSQL "select COALESCE(min(number_of_guesses), 0) from games where user_id=$USER_ID")

  echo -e "\nWelcome back, $USER_NAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GUESS guesses.\n"
fi

START_GAME $USER_ID

