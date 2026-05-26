# Linux Troubleshooting Runbook

## Overview

This project contains simple Bash scripts used for basic Linux troubleshooting and system administration tasks.

The goal of this lab is to practice real Linux commands, Bash scripting, service checks, disk checks, log parsing, port testing, and log backups.

---

## Scripts Included

| Script | Purpose |
|---|---|
| `check_service.sh` | Checks if a service is running. If it is stopped, the script tries to restart it. |
| `disk_alert.sh` | Checks disk usage and prints an alert if usage is over 80%. |
| `log_error_summary.sh` | Reads a log file and summarizes ERROR, WARN, and repeated messages. |
| `port_check.sh` | Checks if a port is open on a server. |
