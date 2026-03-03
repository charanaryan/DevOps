#!/bin/bash

<< comment
This is a tutorial for the FOR LOOP
comment

for (( num=$2 ; num<=$3 ; num++ ))
do
	echo "$1$num created"

done
