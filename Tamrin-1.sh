#!/bin/bash

read -p "Please enter a number:" Number

if [ $Number -gt 10 ]
then
  echo "The number is larger than 10"
elif [ $Number -eq 10 ] 
then 
  echo "The number is equal to 10"
else 
  echo "The number is less than 10"
  
fi
