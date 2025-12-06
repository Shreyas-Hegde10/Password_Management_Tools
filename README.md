# Bash Password Tools

This project contains two Bash scripts:

1. **Password Generator**
2. **Password Manager (Unsecure Version)**

 I'm currently building this project to help me quickly generate passwords and store them in a simple local database while learning Bash scripting fundamentals.

> ⚠️ **Security Note:**  
> The password manager in this project stores passwords in plain text  
> and should not be used for real, sensitive credentials.  
> A secure, encrypted version will be added in a future update.

---

## Features

### Password Generator
- Prompts the user for a desired password length
- Validates length input (must be numeric)
- Uses OpenSSL & Base64 encoding to generate a random password
- Loops until a valid length is entered
- Prints the final generated password

### Password Manager (Unsecure)
- Stores account–password pairs in a `passwords.txt` file
- Lets the user:
  - Add a new password
  - Retrieve a stored password
  - View all stored password entries
- Uses a simple command-line menu system

---

## Usage

### 1. Clone the repository
```bash
git clone https://github.com/<your-username>/bash-password-tools.git
cd bash-password-tools
