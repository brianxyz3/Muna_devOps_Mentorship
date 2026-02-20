#!/usr/bin/env bash
#########################################################
# Script Name: calculator_script.sh
# Description: This script is a mini calculator, that runs add, subtract, divide or multiply on 2 numbers
# Author: Chima Brian
# Date: 2026-2-13
# Version: 1.0
########################################################


echo "Brian's Mini Calculator"

read -p "Enter your fullname (e.g Firstname Lastname) " FIRSTNAME LASTNAME
if [ -n "$FIRSTNAME" ]; then
	echo "Welcome ${FIRSTNAME}. Let's get solving!"
else
	echo "Using default."
	FIRSTNAME="Jane"
	LASTNAME="Doe"
	echo "Alright ${FIRSTNAME} ${LASTNAME}, Straigth to business. I like it!"
fi



while true; do
	read -p "Enter the first number: " NUM1
	if [[ "$NUM1" =~ ^[0-9]+$ ]]; then
		break
	else
		echo "Enter a valid number"
	fi
done

echo ""

while true; do
	read -p "Enter the second number: " NUM2
	if [[ "$NUM2" =~ ^[0-9]+$ ]]; then
		break
	else
		echo "Enter a valid number"
	fi
done

echo ""

echo "========================"

echo "What are we doing today?"
echo "1) Addition"
echo "2) Substraction"
echo "3) Multiplication"
echo "4) Division"

echo "========================"


while true; do

	read -p "Choose an arithmetic operation: " OPERATION
	case $OPERATION in
		1)
			echo "${NUM1} + ${NUM2} = $((NUM1 + NUM2))"
			break
		;;
		2)
			echo "${NUM1} - ${NUM2} = $((NUM1 - NUM2))"
			break
		;;
		3)
			echo "${NUM1} * ${NUM2} = $((NUM1 * NUM2))"
			break
		;;

		4)
			if [ "$NUM2" -eq 0 ]; then
				echo "An integer is not divisible by zero"
				break
			fi
			echo "${NUM1} / ${NUM2} = $((NUM1 / NUM2))"
			break
		;;

		*)
			echo "Oops, I can't do that... For now"
			echo ""
		;;
	esac
done


exit 0
