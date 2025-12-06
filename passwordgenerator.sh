#!/bin/bash 

generate_password(){
	local default_length=10
	local password_length

	while true; do
		# Prompt user 
		read -p "Enter password length (default $default_length): " password_length

		#If empty, use default password length
		password_length=${password_length:-$default_length}

		# Validate numeric input
		if [[ "$password_length" =~ ^[0-9]+$ ]]; then
			break
		else
			echo "Error: Please enter a valid number." >&2
		fi
	done

	# Generate password
	local password
	password=$(openssl rand -base64 48 | cut -c1-$password_length)

	# Print generated password
	echo "Generated password: $password"
}
generate_password
