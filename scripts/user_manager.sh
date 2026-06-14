#!/bin/bash

show_help() {
    echo "Usage:"
    echo "$0 add <username>"
    echo "$0 delete <username>"
    echo "$0 list"
}

case "$1" in

add)

    if [ -z "$2" ]; then
        echo "Username required"
        exit 1
    fi

    if id "$2" >/dev/null 2>&1; then
        echo "User already exists"
    else
        useradd -m "$2"
        passwd "$2"
        echo "User created"
    fi
    ;;

delete)

    if [ -z "$2" ]; then
        echo "Username required"
        exit 1
    fi

    userdel -r "$2"
    echo "User deleted"
    ;;

list)

    cut -d: -f1 /etc/passwd
    ;;

*)

    show_help
    exit 1
    ;;

esac
