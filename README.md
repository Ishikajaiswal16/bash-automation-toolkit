# Bash Automation Toolkit

A collection of Linux Bash automation scripts developed for system administration, monitoring, backup management, and user management tasks.

## Features

### 1. Health Monitor

* Monitors CPU, Memory, and Disk utilization
* Generates alerts when thresholds are exceeded
* Suitable for scheduled execution using cron jobs

### 2. Log Parser

* Parses application log files
* Counts INFO, WARN, and ERROR entries
* Generates timestamped summary reports

### 3. Automated Backup

* Creates compressed `.tar.gz` backups
* Uses timestamp-based naming
* Automatically removes backups older than 7 days

### 4. Server Setup Automation

* Installs Git, Docker, Nginx, and UFW
* Creates a non-root user
* Configures firewall rules
* Supports idempotent execution

### 5. User Account Manager

* Add Linux users
* Delete Linux users
* List existing users
* Includes basic input validation

## Project Structure

```text
bash-automation-toolkit/
├── backups/
├── logs/
├── sample_logs/
│   └── app.log
├── screenshots/
├── scripts/
│   ├── health_monitor.sh
│   ├── log_parser.sh
│   ├── backup.sh
│   ├── server_setup.sh
│   └── user_manager.sh
├── tests/
│   ├── test_health_monitor.sh
│   ├── test_log_parser.sh
│   ├── test_backup.sh
│   ├── test_server_setup.sh
│   └── test_user_manager.sh
├── .gitignore
└── README.md
```

## Prerequisites

* Linux (Ubuntu recommended)
* Bash Shell
* Git
* Cron
* Root/Sudo privileges for administrative scripts

## Usage

### Health Monitor

```bash
./scripts/health_monitor.sh
```

### Log Parser

```bash
./scripts/log_parser.sh sample_logs/app.log
```

### Backup Script

```bash
./scripts/backup.sh sample_logs
```

### Server Setup

```bash
sudo ./scripts/server_setup.sh
```

### User Manager

Add User:

```bash
sudo ./scripts/user_manager.sh add testuser
```

Delete User:

```bash
sudo ./scripts/user_manager.sh delete testuser
```

List Users:

```bash
./scripts/user_manager.sh list
```

## Running Tests

```bash
cd tests

./test_health_monitor.sh
./test_log_parser.sh
./test_backup.sh
./test_server_setup.sh
./test_user_manager.sh
```

## Example Cron Configuration

Run health monitoring every hour:

```cron
0 * * * * /root/bash-automation-toolkit/scripts/health_monitor.sh
```

## Technologies Used

* Linux
* Bash Scripting
* Cron Jobs
* Git & GitHub
* Shell Utilities (grep, awk, sed, tar, find)

## Learning Outcomes

This project demonstrates:

* Linux system administration
* Bash scripting
* Process automation
* Backup management
* Log analysis
* User management
* Git version control
* Basic shell script testing


## Screenshots

### Health Monitor

![Health Monitor](screenshots/health_monitor.jpg)

### Log Parser

![Log Parser](screenshots/sample_log.jpg)

### Backup Script

![Backup Script](screenshots/backup.jpg)

### Test Execution

![Tests](screenshots/test.jpg)


## Author

Ishika Jaiswal

