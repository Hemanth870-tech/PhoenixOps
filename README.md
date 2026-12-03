
# PhoenixOps

### Self-Healing Cloud Infrastructure with Automated Remediation

![AWS](https://img.shields.io/badge/AWS-Cloud-FF9900)
![Terraform](https://img.shields.io/badge/Terraform-IaC-844FBA)
![Puppet](https://img.shields.io/badge/Puppet-Configuration-FE5000)
![Nagios](https://img.shields.io/badge/Nagios-Monitoring-000000)
![Python](https://img.shields.io/badge/Python-Automation-3776AB)
![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-CI%2FCD-2088FF)
![Status](https://img.shields.io/badge/Status-In_Development-yellow)

## Project Overview

PhoenixOps is a self-healing cloud infrastructure project
designed to automate infrastructure provisioning,
configuration management, continuous monitoring,
failure detection, and automated remediation on AWS.

The project aims to reduce manual intervention,
minimize service downtime, and improve infrastructure
reliability through an automated closed-loop recovery system.

## Problem Statement

Traditional infrastructure operations rely heavily on
manual failure detection, troubleshooting, and recovery.

This increases service downtime, operational overhead,
and Mean Time to Repair (MTTR).

PhoenixOps addresses these challenges by integrating
infrastructure monitoring with automated configuration
management and event-driven remediation.

## Proposed Architecture

Terraform provisions AWS infrastructure, Puppet maintains
the desired server configuration, and Nagios continuously
monitors service availability.

When a confirmed failure occurs, a Python-based remediation
engine triggers Puppet through AWS Systems Manager to
restore the affected service and verify its recovery.

## Planned Features

- Automated AWS infrastructure provisioning
- Infrastructure as Code using Terraform
- Configuration management using Puppet
- Continuous monitoring using Nagios
- Automatic node discovery using PuppetDB
- Event-driven self-healing mechanism
- Python-based remediation engine
- Secure remote execution using AWS Systems Manager
- Centralized logging using Amazon CloudWatch
- Automated email notifications using Amazon SNS
- CI/CD using GitHub Actions
- Infrastructure security scanning using Checkov
- Automated unit testing using Pytest
- Chaos engineering and reliability testing
- MTTD and MTTR measurement

## Technology Stack

| Category | Technologies |
|----------|--------------|
| Cloud Platform | AWS |
| Infrastructure as Code | Terraform |
| Configuration Management | Puppet, PuppetDB |
| Monitoring | Nagios Core |
| Automation | Python, Boto3, Bash |
| CI/CD | GitHub Actions |
| Security Scanning | Checkov |
| Testing | Pytest |
| Operating System | Ubuntu Linux |
| Web Server | Nginx |
| Version Control | Git, GitHub |

## AWS Services

- Amazon EC2
- Amazon VPC
- Amazon EBS
- AWS IAM
- Amazon S3
- AWS Systems Manager
- Amazon CloudWatch
- Amazon SNS
- AWS Budgets

## Project Structure

    PhoenixOps/
    ├── terraform/
    ├── puppet/
    ├── nagios/
    ├── automation/
    ├── scripts/
    ├── tests/
    ├── docs/
    ├── .github/workflows/
    ├── .gitignore
    ├── requirements.txt
    ├── requirements-dev.txt
    └── README.md

## Project Progress

- [x] AWS account creation
- [x] Local development environment
- [ ] AWS account security verification
- [ ] GitHub repository setup
- [ ] Terraform infrastructure provisioning
- [ ] Linux server configuration
- [ ] Puppet configuration management
- [ ] Nagios monitoring
- [ ] PuppetDB automatic discovery
- [ ] Core self-healing mechanism
- [ ] Python and AWS SSM integration
- [ ] CloudWatch and SNS integration
- [ ] CI/CD pipeline
- [ ] Chaos engineering and reliability testing
- [ ] Security and cost optimization
- [ ] Final documentation and demonstration

## Project Status

Currently under active development.

Architecture diagrams, deployment instructions,
implementation details, and reliability test results
will be added as the project progresses.

## Dynamic Infrastructure Discovery

PhoenixOps integrates PuppetDB with Puppet Server to generate Nagios monitoring configurations dynamically using Puppet exported resources.

### Implemented Workflow

1. Terraform provisions a web server.
2. Puppet Agent authenticates with Puppet Server.
3. Puppet installs and configures Nginx.
4. Monitoring resources are exported to PuppetDB.
5. The Control Server collects exported resources.
6. Puppet generates Nagios host and service configurations.
7. Nagios configuration is validated and reloaded.
8. The newly provisioned web server becomes monitored.

Resource collection and Nagios reload are currently initiated manually.

### Current Infrastructure Status

| Component | Status |
|---|---|
| Terraform Infrastructure | Implemented |
| Puppet Configuration Management | Implemented |
| Nagios Monitoring | Implemented |
| PostgreSQL Integration | Implemented |
| PuppetDB Integration | Implemented |
| Dynamic Monitoring Discovery | Validated |
| Automated Remediation | Upcoming |
| Python Remediation Engine | Upcoming |
| CloudWatch and SNS | Upcoming |
| CI/CD Pipeline | Upcoming |

### Monitoring Validation

- 3 monitored hosts
- 11 monitored services
- 180 Nagios commands
- 0 configuration warnings
- 0 configuration errors

Detailed validation results: [Phase 8 — PuppetDB and Automated Discovery](docs/test-results/phase-8-puppetdb-discovery-validation.md).

## Automated Self-Healing Pipeline

PhoenixOps integrates Nagios, AWS Systems Manager and Puppet to automatically detect and remediate web infrastructure failures.

### Implemented Capabilities

- Event-driven remediation on HARD CRITICAL monitoring states.
- Automated Nginx service recovery.
- Automated recreation of missing managed webpages.
- Automated correction of unauthorized webpage content.
- Secure remote execution through restricted SSM documents.
- Host-level locking to prevent concurrent remediation.
- Ten-minute remediation cooldown.
- Immediate HTTP availability and content verification.
- Timestamped remediation and recovery logging.

### Observed Recovery Performance

| Metric | Result |
|---|---|
| Nginx remediation execution confirmation | 7 seconds from HARD CRITICAL |
| Content drift verified recovery | 17 seconds from HARD CRITICAL |
| Content drift verification attempts | 1 |
| Concurrent duplicate prevention | PASS |
| Cooldown enforcement | PASS |

These results represent individual validation experiments rather than average MTTR measurements.

Detailed validation: [Phase 9 — Automated Remediation Validation](docs/test-results/phase-9-remediation-validation.md)


## Phase 10 — Python Remediation Engine

Status: Completed

PhoenixOps uses a modular Python remediation engine to orchestrate
automated recovery across managed AWS EC2 instances.

### Remediation Capabilities

- Dynamic EC2 discovery using Boto3
- Failure classification and policy-based decisions
- Automated AWS SSM command execution
- Puppet desired-state restoration
- Retry management with exponential backoff
- Host-level locking and duplicate prevention
- Persistent state and cooldown enforcement
- Structured JSON incident logging
- Automated HTTP recovery verification
- Escalation management and operator reconciliation

### Validation Results

| Metric | Result |
|---|---|
| Automated unit tests | 153 passed |
| Live recovery tests | 2/2 successful |
| Nginx recovery duration | 15.52 seconds |
| Content drift recovery duration | 15.56 seconds |
| Average Python recovery duration | 15.54 seconds |
| Duplicate prevention | Passed |
| Live cooldown enforcement | Passed |
| Final monitored services | 11/11 healthy |

Recovery durations represent Python engine detection to verified
HTTP recovery, excluding initial Nagios detection and confirmation.

Retry and escalation logic are unit tested. CloudWatch and SNS
integration will be implemented in Phase 11.

Detailed validation:
[Phase 10 Validation Report](docs/test-results/phase-10-python-remediation-validation.md)

## Observability and Incident Notification

PhoenixOps integrates Amazon CloudWatch and Amazon SNS
with its automated remediation pipeline.

- Centralized Nagios and structured Python incident logs.
- Automated log collection using CloudWatch Agent.
- Custom recovery duration and remediation metrics.
- CloudWatch alarms for operational anomalies.
- SNS email notifications for incident escalation.
- Scoped IAM permissions and seven-day log retention.
- Verified automated Nginx recovery in 10.55 seconds
  following confirmed failure detection.
- 153 passing Python unit tests.
## CI/CD Pipeline

PhoenixOps uses GitHub Actions to automate:

- Python testing across Python 3.10 and 3.12.
- Terraform formatting and validation.
- Checkov infrastructure security scanning.
- Puppet and ShellCheck validation.
- Deployment artifact packaging and SHA256 verification.

Validated artifacts are deployed through a controlled manual
deployment process with production backups, configuration
validation and functional smoke testing.

### Validation Status

- Python unit tests: 153 passed.
- Nagios configuration: 0 warnings and 0 errors.
- Terraform final plan: No infrastructure changes.
- Automated remediation smoke test: Passed.

AWS OIDC-based automated deployment is deferred.
## Chaos Testing and Recovery Evaluation

PhoenixOps was validated through five controlled fault injections
covering Nginx service failure, website file deletion, content drift
and Nginx package removal.

| Metric | Result |
|---|---:|
| Successful recoveries | 5/5 |
| Observed recovery success rate | 100% |
| Mean Time to Detect | 26.531 s |
| Mean Time to Recover | 158.713 s |
| Mean remediation duration | 11.147 s |
| Production regression tests | 277 passed |

- [Phase 13 validation report](docs/test-results/phase-13-chaos-validation.md)
- [Experiment evidence](docs/test-results/phase-13/experiment-results.json)

Results represent controlled development-environment experiments.


## Security and Cost Optimization

- Dedicated IAM roles and restricted remediation permissions.
- Security group-based network access controls.
- IMDSv2 enforcement and encrypted EBS storage.
- Restricted application permissions and authenticated monitoring.
- Unnecessary RPC service disabled.
- Local log rotation and seven-day CloudWatch retention.
- Temporary deployment resource cleanup.
- Terraform infrastructure synchronization verified.

[Phase 14 security validation report](docs/test-results/phase-14-security-validation.md)
