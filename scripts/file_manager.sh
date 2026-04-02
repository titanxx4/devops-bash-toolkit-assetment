#!/bin/bash

mkdir -p ../logs
log_file="../logs/file_manager.log"

log_action() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> "$log_file"
}

show_usage() {
    echo "Usage: $0 {create|delete|list|rename} [arguments]"
    echo ""
    echo "Commands:"
    echo "  create <filename>          - Create a new file"
    echo "  delete <filename>          - Delete a file"
    echo "  list [directory]           - List files in directory"
    echo "  rename <oldname> <newname> - Rename a file"
    exit 1
}

if [ $# -lt 1 ]; then
    show_usage
fi

command=$1
shift

case $command in
    create)
        if [ $# -ne 1 ]; then
            echo "Error: create requires filename"
            show_usage
        fi
        filename=$1
        if [ -e "$filename" ]; then
            echo "Error: File '$filename' already exists"
            log_action "FAILED: Create '$filename' - Already exists"
            exit 1
        fi
        touch "$filename"
        echo "File '$filename' created"
        log_action "SUCCESS: Created '$filename'"
        ;;
    delete)
        if [ $# -ne 1 ]; then
            echo "Error: delete requires filename"
            show_usage
        fi
        filename=$1
        if [ ! -e "$filename" ]; then
            echo "Error: File '$filename' does not exist"
            log_action "FAILED: Delete '$filename' - Not found"
            exit 1
        fi
        rm "$filename"
        echo "File '$filename' deleted"
        log_action "SUCCESS: Deleted '$filename'"
        ;;
    list)
        dir="."
        if [ $# -eq 1 ]; then
            dir=$1
        fi
        if [ ! -d "$dir" ]; then
            echo "Error: Directory '$dir' does not exist"
            log_action "FAILED: List '$dir' - Not found"
            exit 1
        fi
        echo "Listing files in '$dir':"
        ls -la "$dir"
        log_action "Listed directory '$dir'"
        ;;
    rename)
        if [ $# -ne 2 ]; then
            echo "Error: rename requires old and new filename"
            show_usage
        fi
        old=$1
        new=$2
        if [ ! -e "$old" ]; then
            echo "Error: File '$old' does not exist"
            log_action "FAILED: Rename '$old' - Not found"
            exit 1
        fi
        if [ -e "$new" ]; then
            echo "Error: File '$new' already exists"
            log_action "FAILED: Rename to '$new' - Already exists"
            exit 1
        fi
        mv "$old" "$new"
        echo "Renamed '$old' to '$new'"
        log_action "SUCCESS: Renamed '$old' to '$new'"
        ;;
    *)
        echo "Error: Unknown command '$command'"
        show_usage
        ;;
esac
