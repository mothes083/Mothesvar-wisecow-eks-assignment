# Problem Statement 2 – Automation Scripts

This folder contains two Bash automation scripts developed as part of the AccuKnox DevOps Engineer Trainee assignment.

## 1. System Health Monitoring Script

**File:** `system_health.sh`

### Features

- Monitors CPU usage.
- Monitors memory usage.
- Monitors disk usage.
- Counts running processes.
- Displays alerts when configured thresholds are exceeded.

### Configured Thresholds

| Metric | Threshold |
|---|---:|
| CPU | 80% |
| Memory | 80% |
| Disk | 80% |
| Running Processes | 200 |

### Execution

Run these commands from the project root:

```bash
cd problem-2
chmod +x system_health.sh
./system_health.sh
```

## 2. Application Health Checker

**File:** `application_health.sh`

### Features

- Accepts an application URL as an argument.
- Checks the HTTP response code using curl.
- Reports UP for HTTP 2xx responses.
- Reports DOWN for other responses or connection failures.
- Uses connection and total request timeouts.

### Execution

Run from inside the `problem-2` folder:

```bash
./application_health.sh https://www.google.com
```

### Test Results

| Test | HTTP Status | Result |
|---|---:|---|
| Google website | 200 | UP |
| Unreachable local port | 000 | DOWN |

### Technologies Used

- Bash scripting
- Linux
- curl
- AWS EC2 – Amazon Linux 2023
