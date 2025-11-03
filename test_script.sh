#!/bin/bash

LOG_FILE="test_log.txt"
TEST_DIR="/tmp/test_dir_$$" # $$ is the process ID, ensuring a unique name

echo "--- Day 5: Testing Error Handling and Logging ---" | tee "$LOG_FILE"

# --- Test 1: Successful operation ---
echo "TEST 1: Creating directory $TEST_DIR..." | tee -a "$LOG_FILE"
mkdir "$TEST_DIR"
if [ $? -eq 0 ]; then
    echo "SUCCESS: Directory created successfully." | tee -a "$LOG_FILE"
else
    echo "FAILURE: Directory creation failed." | tee -a "$LOG_FILE"
    exit 1
fi
rmdir "$TEST_DIR"

# --- Test 2: Operation expected to fail (permissions error) ---
# Trying to write to a location without permission (e.g., /root)
echo -e "\nTEST 2: Attempting to write a file to /root (Expected to fail)..." | tee -a "$LOG_FILE"
touch /root/temp_test_file.txt 2>/dev/null # Suppress permission denied error on screen

if [ $? -ne 0 ]; then
    echo "SUCCESS: Command failed as expected (Permission Denied)." | tee -a "$LOG_FILE"
    echo "ERROR DETAIL: Exit code was $?" | tee -a "$LOG_FILE"
else
    echo "FAILURE: Unexpected success (Possible security issue)." | tee -a "$LOG_FILE"
fi

echo -e "\nTesting complete. Log saved to $LOG_FILE."
