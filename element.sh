#!/bin/bash

PSQL="psql -U freecodecamp -d periodic_table -t --no-align -c"
if [[ -z $1 ]];
then
  echo Please provide an element as an argument.
fi