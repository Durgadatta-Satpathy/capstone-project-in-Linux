#!/bin/bash

LOG_FILE="/var/log/syslog" # **CHANGE THIS** to the log file you want to monitor
KEYWORDS="ERROR|FAIL|CRITICAL|warning"
ALERT_COUNT=0

# Use tail to get the last 100 lines (or the entire log if smaller)
# then grep for the keywords, and count the occurrences.
ALERT_COUNT=$(tail -n 100 "$LOG_FILE" | grep -i -E "$KEYWORDS" | wc -l)

echo "--- Log Monitoring Report (Last 100 lines of $LOG_FILE) ---"

if [ "$ALERT_COUNT" -gt 0 ]; then
    echo "🚨 ALERT: $ALERT_COUNT potential issues found."
    echo "Details (last 10 matches):"
    # Display the last 10 lines that matched the keywords
    tail -n 100 "$LOG_FILE" | grep -i -E "$KEYWORDS" | tail -n 10
else
    echo "Status: OK. No critical keywords found in the latest entries."
fi
