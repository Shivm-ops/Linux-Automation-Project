#!/bin/bash

echo "Enter 'c' to create a user or 'd' to delete a user:"
read action
echo "Enter the username:"
read username

if [ "$action" == "c" ]; then
    # Check if user exists
    if id "$username" &>/dev/null; then
        echo "User $username already exists!"
    else
        # Try to create user using full path
        # Using /usr/sbin/useradd to ensure command is found
        if sudo /usr/sbin/useradd -m $username; then
            echo "User $username created successfully!"
        else
            echo "Failed to create user."
        fi
    fi

elif [ "$action" == "d" ]; then
    # Try to delete user using full path
    # Using /usr/sbin/userdel to ensure command is found
    if sudo /usr/sbin/userdel -r $username; then
        echo "User $username deleted successfully!"
    else
        echo "Failed to delete user. (Check if user exists or if you have permission)"
    fi

else
    echo "Invalid input."
fi
