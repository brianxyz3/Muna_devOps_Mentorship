#!/usr/bin/env bash
#########################################################
# Script Name: auth_script.sh
# Description: This script is a dummy authentication flow script, that excutes user sign up and sign in without persisting the data permanently>
# Author: Chima Brian
# Date: 2026-2-20
# Version: 1.0
########################################################

set -e

set -u

readonly MAX_RETRIES=3

NEWUSER=""
PASSWORD=""

generate_username() {
	if [ $# -lt 2 ]; then
		echo "Usage: generate_username <FIRSTNAME> <LASTNAME>"
		return 1
	fi
	echo "${1,,}${2,,}@devopsclass.com"
}

create_user() {

	sudo adduser -m $1
	read -sp "User password: " PASSWORD
	echo "" >&2
	echo "$1:$PASSWORD" >&2
	echo "$1"
	sudo usermod -aG sudo $1
}


main() {
	while [[ -z "$NEWUSER" ]]; do
		echo "Create new user"
		read -p "Enter first name: " FIRSTNAME
		read -p "Enter last name: " LASTNAME
		echo ""

		if [ -n "$FIRSTNAME" ] && [ -n "$LASTNAME" ]; then
			USERNAME=$(generate_username $FIRSTNAME $LASTNAME)
			NEWUSER=$(create_user $USERNAME)
			echo "First Name | Last Name | Username"
			echo "$FIRSTNAME | $LASTNAME | $NEWUSER"
		else
			echo "Invalid input. First or last name cannot be empty"
		fi

		echo ""
	done
}


main "$@"

exit 0
