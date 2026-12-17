# Problem Statement 2 – Automation Scripts

This folder contains two Bash automation scripts developed as part of the AccuKnox DevOps Engineer Trainee assignment.

## 1. System Health Monitoring Script

File: `system_health.sh`

### Features
- Monitors CPU usage.
- Monitors memory usage.
- Monitors disk usage.
- Counts running processes.
- Displays alerts when configured thresholds are exceeded.

### Configured Thresholds
- CPU: 80%
- Memory: 80%
- Disk: 80%
- Running Processes: 200

### Execution

```bash
chmod +x system_health.sh
./system_health.sh
