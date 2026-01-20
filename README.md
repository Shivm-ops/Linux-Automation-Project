Linux Automation Project
Project Overview
This project consists of Bash scripts designed to automate routine Linux system administration tasks. It streamlines user management, system monitoring, and file backups, reducing manual effort and minimizing human error—key skills for a DevOps Engineer.

 Project Structure
* **`user_management.sh`**: Automates creating and deleting users (with duplicate checks).
* **`monitor_system.sh`**: Checks disk usage and file permissions to ensure system health.
* **`backup_script.sh`**: Archives the project directory into a compressed `.tar.gz` file with a timestamp.

How to Use

1. Prerequisites
* A Linux or macOS terminal.
* `sudo` access for user management tasks.

2. Setup (Make scripts executable)
Before running the scripts, give them permission to execute:
```bash
chmod +x user_management.sh monitor_system.sh backup_script.sh
