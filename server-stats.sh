#!/bin/bash

################################################################################
# server-stats.sh
#
# This script analyzes and displays basic server performance statistics.
# It provides an overview of CPU, memory, and disk usage, as well as information
# about top processes and system status.
################################################################################

# Set the text color for headers
HEADER_COLOR='\033[1;36m'
NC='\033[0m' # No Color

# Function to print a formatted header
print_header() {
    echo -e "${HEADER_COLOR}--- $1 ---${NC}"
}

# --- System and User Information ---
print_header "System and User Information"
echo "Hostname: $(hostname)"
echo "OS Version:"
cat /etc/os-release 
echo ""
echo "System Uptime:"
uptime
echo ""
echo "Logged-in Users:"
who
echo ""

# --- CPU Usage ---
print_header "CPU Usage"
# Get the first line of top output, which contains CPU stats
# Use awk to print only the total idle percentage and calculate usage.
# The 'us' (user), 'sy' (system), and 'id' (idle) fields are the most important.
top_output=$(top -bn1)
cpu_idle=$(echo "$top_output" | grep "Cpu(s)" | awk '{print $8}' | sed 's/.$//')
cpu_usage=$(awk "BEGIN {print 100 - $cpu_idle}")
echo "Total CPU Usage: ${cpu_usage}%"
echo ""

# --- Memory Usage ---
print_header "Memory Usage"
# Get memory stats in a human-readable format
free -h
echo ""

# --- Disk Usage ---
print_header "Disk Usage"
# Get disk stats in a human-readable format
df -h
echo ""

# --- Top 5 Processes by CPU Usage ---
print_header "Top 5 Processes by CPU"
# The 'ps' command lists processes.
# 'aux' shows all users' processes with full format.
# '--sort=-%cpu' sorts by CPU usage in descending order.
# 'head -n 6' gets the top 5 plus the header row.
ps aux --sort=-%cpu | head -n 6
echo ""

# --- Top 5 Processes by Memory Usage ---
print_header "Top 5 Processes by Memory"
# Similar to the CPU command, but sorts by memory usage.
ps aux --sort=-%mem | head -n 6
echo ""

# --- Failed Login Attempts (Stretch Goal) ---
print_header "Failed Login Attempts (Last 24 Hours)"
# The 'journalctl' command is used to query the systemd journal.
# This command specifically looks for failed SSH login attempts from the last 24 hours.
# This may vary depending on your Linux distribution.
journalctl --since "24 hours ago" | grep "Failed password" | tail -n 5
echo ""

echo "Analysis complete."
