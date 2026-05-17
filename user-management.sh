#!/bin/bash

while true
do
    echo "======================================="
    echo "      LINUX USER MANAGEMENT"
    echo "======================================="
    echo "1. Create User"
    echo "2. Delete User"
    echo "3. Create Group"
    echo "4. Add User to Group"
    echo "5. Exit"
    echo "======================================="

    read -p "Enter your choice: " choice

    case $choice in

        1)
            read -p "Enter username: " username
            sudo useradd $username
            sudo passwd $username
            echo "User created successfully."
            ;;

        2)
            read -p "Enter username to delete: " username
            sudo userdel -r $username
            echo "User deleted successfully."
            ;;

        3)
            read -p "Enter group name: " groupname
            sudo groupadd $groupname
            echo "Group created successfully."
            ;;

        4)
            read -p "Enter username: " username
            read -p "Enter group name: " groupname
            sudo usermod -aG $groupname $username
            echo "User added to group successfully."
            ;;

        5)
            echo "Exiting..."
            exit
            ;;

        *)
            echo "Invalid option. Please try again."
            ;;

    esac

    echo ""
done
