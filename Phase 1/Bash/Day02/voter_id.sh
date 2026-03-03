#!/bin/bash

<< disclaimer

This well teach you about the arguments and the if else statement

disclaimer

echo "Neetalog hai $0 $1 $2"

read -p "Enter the age: " age

if [[ age -gt 18 ]];
then
	echo "Chalo de hi do vote"

elif [[ age -eq 18 ]];
then
	echo "Ready ho jaao"

else
	echo "Jaa ke Dudh pee"
fi
