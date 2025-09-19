#!/bin/bash

PSQL="psql -U freecodecamp -d periodic_table -t --no-align -c"

if [[ -z "$1" ]];
then
  echo -e "\nPlease provide an element as an argument."
  exit 0
fi

SEARCH_ELEMENT="$1"

QUERY_RESULT=$($PSQL "SELECT e.atomic_number, e.name, e.symbol, t.type, p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius FROM elements e JOIN properties p USING(atomic_number) JOIN types t USING(type_id) WHERE e.atomic_number::text = '$SEARCH_ELEMENT' OR e.symbol = '$SEARCH_ELEMENT' OR e.name = '$SEARCH_ELEMENT';")

if [[ -z "$QUERY_RESULT" ]];
then
  echo -e "\nI could not find that element in the database."
else
  while IFS='|' read ATOMIC_NUMBER NAME SYMBOL TYPE ATOMIC_MASS MELTING_POINT BOILING_POINT
  do
    echo -e "\nThe element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
  done <<< $QUERY_RESULT
fi
