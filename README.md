# AccuKnox DevOps Engineer Trainee Assignment

**Repository:** [Mothesvar-wisecow-eks-assignment](https://github.com/mothes083/Mothesvar-wisecow-eks-assignment)

This repository contains my solutions for the AccuKnox DevOps Engineer Trainee assignment.

## Problem Statement 1 – Deploy Wisecow Application on Amazon EKS

### Project Overview

The Wisecow application is containerized using Docker and prepared for deployment on Amazon Elastic Kubernetes Service (EKS).

### Technologies Used

- AWS EC2
- Amazon EKS
- Docker
- Kubernetes
- Amazon ECR
- GitHub Actions
- Nginx
- TLS/HTTPS
- Linux

### Implementation

1. Created a Dockerfile to containerize the Wisecow application.
2. Created Kubernetes Deployment and Service manifests.
3. Configured GitHub Actions for Docker image build and push to Amazon ECR.
4. Configured AWS authentication using OpenID Connect (OIDC).
5. Added Kubernetes deployment commands to the CI/CD workflow.
6. Added Nginx configuration and TLS support for secure communication.

### Project Files

| File | Description |
|---|---|
| `Dockerfile` | Builds the Wisecow Docker image |
| `deployment.yaml` | Kubernetes Deployment configuration |
| `service.yaml` | Kubernetes Service configuration |
| `nginx.conf` | Nginx configuration for HTTPS |
| `.github/workflows/deploy.yml` | GitHub Actions CI/CD workflow |
| `wisecow.sh` | Original Wisecow application script |

### CI/CD Workflow

The workflow is configured to:

- Trigger on pushes to the `main` branch.
- Authenticate with AWS using OIDC.
- Log in to Amazon ECR.
- Build and push the Docker image.
- Configure access to the EKS cluster.
- Update the Kubernetes Deployment.

**Note:** The workflow uses a self-hosted runner. The runner was removed after the successful workflow runs, so a registered runner is required for future executions.

---

## Problem Statement 2 – Bash Automation Scripts

Two Bash scripts were developed and tested on Amazon Linux 2023 running on AWS EC2.

### 1. System Health Monitoring

**File:** `problem-2/system_health.sh`

Features:
- Monitors CPU usage.
- Monitors memory usage.
- Monitors disk usage.
- Counts running processes.
- Displays alerts when configured thresholds are exceeded.

Configured thresholds:

| Metric | Threshold |
|---|---:|
| CPU | 80% |
| Memory | 80% |
| Disk | 80% |
| Running processes | 200 |

**Execution:**

```bash
chmod +x system_health.sh
./system_health.sh
```

### 2. Application Health Checker

**File:** `problem-2/application_health.sh`

Features:
- Accepts an application URL as an argument.
- Checks the HTTP response code using curl.
- Reports UP for HTTP 2xx responses.
- Reports DOWN for other responses or connection failures.

**Execution:**

```bash
chmod +x application_health.sh
./application_health.sh https://www.google.com
```

**Test Results:**

| Test | HTTP Status | Result |
|---|---:|---|
| Google website | 200 | UP |
| Unreachable local port | 000 | DOWN |

### Technologies Used

- Bash scripting
- Linux
- curl
- AWS EC2 – Amazon Linux 2023

---

## Repository Structure

```text
Mothesvar-wisecow-eks-assignment/
│
├── .github/
│   └── workflows/
│       └── deploy.yml
│
├── problem-2/
│   ├── README.md
│   ├── system_health.sh
│   └── application_health.sh
│
├── Dockerfile
├── deployment.yaml
├── service.yaml
├── nginx.conf
├── wisecow.sh
├── .gitignore
└── README.md
```

## Author

**Mothesvar N.**

GitHub: [https://github.com/mothes083](https://github.com/mothes083)
