#!/bin/bash

PSQL="psql -U freecodecamp -d periodic_table -t --no-align -c"

if [[ -z "$1" ]];
then
  echo Please provide an element as an argument.
fi

SEARCH_ELEMENT="$1"

QUERY_RESULT=$($PSQL "SELECT COUNT(*) FROM elements WHERE atomic_number::text = '$SEARCH_ELEMENT' OR symbol = '$SEARCH_ELEMENT' OR name = '$SEARCH_ELEMENT';")

