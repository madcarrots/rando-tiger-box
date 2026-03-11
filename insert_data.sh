#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.
echo $($PSQL "DROP TABLE IF EXISTS game_dump CASCADE")

# create dump
echo $($PSQL "CREATE TABLE game_dump()")

# add columns
echo $($PSQL "ALTER TABLE game_dump 
  ADD COLUMN id SERIAL PRIMARY KEY, 
  ADD COLUMN year INT NOT NULL,  
  ADD COLUMN round VARCHAR NOT NULL, 
  ADD COLUMN winner VARCHAR NOT NULL,  
  ADD COLUMN opponent VARCHAR NOT NULL,  
  ADD COLUMN winner_goals INT NOT NULL,  
  ADD COLUMN opponent_goals INT NOT NULL")

# copy csv
cat games.csv | while IFS=',' read year round winner opponent winner_goals opponent_goals
do
  $($PSQL "INSERT INTO game_dump(year, round, winner, opponent, winner_goals, opponent_goals) 
  VALUES($year, '$round', '$winner', '$opponent', $winner_goals, $opponent_goals)")
 
done
# add winners to teams
echo $($PSQL "INSERT INTO teams(name) SELECT DISTINCT winner FROM game_dump ON CONFLICT (name) DO NOTHING")

# add opponents to teams
echo $($PSQL "INSERT INTO teams(name) SELECT DISTINCT opponent FROM game_dump ON CONFLICT (name) DO NOTHING")

# convert names to ids
echo $($PSQL "UPDATE game_dump SET winner = (SELECT teams.team_id from teams WHERE game_dump.winner = teams.name)")
echo $($PSQL " UPDATE game_dump SET opponent = (SELECT teams.team_id from teams WHERE game_dump.opponent = teams.name)")

# populate games
echo $($PSQL "INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals) SELECT year, round, winner::integer, opponent::integer, winner_goals, opponent_goals FROM game_dump")


