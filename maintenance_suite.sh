#!/bin/bash

# Clear the screen and show the menu
show_menu() {
    clear
    echo "=========================================="
    echo "  🛠️ System Maintenance Suite Menu 🛠️ "
    echo "=========================================="
    echo "1. Run Automated System Backup (Day 1)"
    echo "2. Run System Updates and Clean Up (Day 2)"
    echo "3. Run Log Monitoring Script (Day 3)"
    echo "4. Test Error Handling and Logging (Day 5 Task)"
    echo "5. Exit"
    echo "=========================================="
}

# Main loop
while true; do
    show_menu
    read -p "Enter your choice (1-5): " CHOICE

    case "$CHOICE" in
        1)
            ./backup_script.sh
            read -p "Press Enter to continue..."
            ;;
        2)
            ./maintenance_script.sh
            read -p "Press Enter to continue..."
            ;;
        3)
            ./log_monitor.sh
            read -p "Press Enter to continue..."
            ;;
        4)
            ./test_script.sh # Execute the Day 5 test script
            read -p "Press Enter to continue..."
            ;;
        5)
            echo "Exiting Maintenance Suite. Goodbye!"
            break
            ;;
        *)
            echo "Invalid choice. Please enter a number between 1 and 5."
            read -p "Press Enter to continue..."
            ;;
    esac
done
