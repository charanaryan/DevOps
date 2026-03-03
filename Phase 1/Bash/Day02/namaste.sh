#!/bin/bash

name="Aryan"

echo "$name will be here tonight"

echo "Enter the usename: "

read username

echo "You entered the username $username"

a=2

b=4

echo "$((a+b))"

sudo useradd -m $username

echo "Successfully added new user"

