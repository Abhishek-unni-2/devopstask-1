# Server Stats Script

## Overview
This is a simple **Bash script** designed to provide a quick, at-a-glance analysis of a Linux server's performance.  
It gathers and displays key statistics about **CPU, memory, disk usage, top processes, and system info**.

---

## 🔗 Project Link
This project is part of the [Server Performance Stats Project on Roadmap.sh](https://roadmap.sh/projects/server-stats)

---

## ✨ Features
- **Total CPU Usage**: Calculates overall CPU usage percentage.  
- **Memory Usage**: Shows total, used, and free memory in a human-readable format.  
- **Disk Usage**: Displays disk space usage for all mounted filesystems.  
- **Top Processes**: Lists the top 5 processes consuming the most CPU and memory.  
- **System Information**: Provides details on hostname, OS version, uptime, and logged-in users.  
- **Failed Login Attempts** *(optional)*: Queries system logs for recent failed login attempts.  

---

## 📦 Prerequisites
The script uses standard Linux utilities, usually pre-installed:
- `top`
- `free`
- `df`
- `ps`
- `hostname`
- `uptime`
- `who`
- `cat`  
- `journalctl` *(required for failed login attempts)*  

---

## 🚀 Usage
1. **Save the file**: Make sure the script is saved as `server-stats.sh`.  
2. **Make it executable**:
   ```bash
   chmod +x server-stats.sh




Run the script:

./server-stats.sh

🔎 Explanation of Commands

top -bn1: Provides a snapshot of CPU usage.

free -h: Reports memory usage in human-readable format.

df -h: Shows disk usage in human-readable format.

ps aux: Lists all running processes.

ps aux --sort=-%cpu | head -n 6: Displays top 5 CPU-consuming processes.

journalctl: Queries logs (used here to check failed SSH login attempts).

📄 License

This project is licensed under the MIT License.


👉 Add that `Project Link` section at the top (with the Roadmap.sh URL).  
Then commit and push again:  

```bash
git add README.md
git commit -m "Added project URL to README"
git push



