#!/bin/bash

set -euo pipefail

mkdir -p ../logs
log_file="../logs/app.log"

log_action() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> "$log_file"
}

run_user_info() {
    echo "Running user_info.sh..."
    ./user_info.sh
}

run_system_check() {
    echo "Running system_check.sh..."
    ./system_check.sh
}

run_file_manager_demo() {
    echo "Running file_manager.sh demo..."
    echo "Creating test file..."
    ./file_manager.sh create demo_test.txt
    echo "Listing files..."
    ./file_manager.sh list
    echo "Renaming file..."
    ./file_manager.sh rename demo_test.txt demo_renamed.txt
    echo "Deleting file..."
    ./file_manager.sh delete demo_renamed.txt
}

run_backup() {
    echo "Running backup.sh..."
    read -p "Enter directory to backup (press Enter for current): " dir
    if [ -z "$dir" ]; then
        ./backup.sh .
    else
        ./backup.sh "$dir"
    fi
}

run_process_monitor() {
    echo "Running process_monitor.sh..."
    ./process_monitor.sh
}

run_all() {
    echo "Running ALL scripts..."
    log_action "Starting complete suite"
    run_user_info
    echo ""
    run_system_check
    echo ""
    run_file_manager_demo
    echo ""
    run_backup
    echo ""
    run_process_monitor
    log_action "Completed all scripts"
    echo "✅ All scripts completed!"
}

show_menu() {
    clear
    echo "========================================="
    echo "   DevOps Bash Toolkit - Main Menu"
    echo "========================================="
    echo "1. Run ALL scripts"
    echo "2. User Info"
    echo "3. System Check"
    echo "4. File Manager (Demo)"
    echo "5. Backup"
    echo "6. Process Monitor"
    echo "7. Exit"
    echo "========================================="
}

while true; do
    show_menu
    read -p "Enter your choice [1-7]: " choice
    
    case $choice in
        1) run_all ;;
        2) run_user_info ;;
        3) run_system_check ;;
        4) run_file_manager_demo ;;
        5) run_backup ;;
        6) run_process_monitor ;;
        7) echo "Goodbye!"; log_action "User exited"; exit 0 ;;
        *) echo "Invalid choice. Please enter 1-7."; sleep 2 ;;
    esac
    
    echo ""
    read -p "Press Enter to continue..."
done
