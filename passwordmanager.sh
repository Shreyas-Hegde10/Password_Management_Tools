#!/bin/bash 

password_manager(){
	# Password database file 
	local password_file
	password_file="passwords.txt"
	
	# Checking if the database file exists
	if [ ! -e "$password_file" ]; then 
		touch "$password_file"
	fi

	# Function to add a new password 
	add_password(){
		read -p "Enter the account name: " account 
		read -p "Enter the password: " password 
		echo "$account: $password" >> "$password_file"
		echo "Password added for $account."
	}

	# Function to retrieve password based on account
	get_password(){
		read -p "Enter the account name: " account
		password=$(grep "^$account:" "$password_file" | cut -d " " -f 2)
		
		if [ -n "$password" ]; then 
			echo "Password found for $account: $password"
		else 
			echo "Password not found for $account."
		fi

	}

	# Function to view password database file 
	view_password(){
		if [ -s "$password_file" ]; then 
			echo "----- Stored Passwords -----"
			cat "$password_file"
			echo "----------------------------"
		else 
			echo "No passwords have been saved yet."
		fi 
	}
	
	# Menu for password manager
	while true; do
		echo " "
		echo "Shreyas's Password Manager Menu:" 
		echo "1. Add a new password" 
		echo "2. Retrieve a password" 
		echo "3. View all passwords"
		echo "4. Quit"
 
		echo " "
		read -p "Choose an option (1/2/3/4):" choice 
		echo " "

		case $choice in
			1) add_password;;
			2) get_password;; 
			3) view_password;;
			4) exit;;
			*) echo "Invalid option";;
		esac
	done
}
password_manager


