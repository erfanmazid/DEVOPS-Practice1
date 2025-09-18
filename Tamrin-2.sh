#!/bin/bash

let max=-9999999999999999
let min=99999999999999999

for i in {1..20}
do 
  read -p "Please enter number $i: " number
  
  if [ $number -gt $max ] 
  then
    max=$number
  fi

  if [ $number -lt $min ] 
  then 
    min=$number
  fi
  
done

echo "The largest number is: $max"
echo "The smallest number is: $min"

