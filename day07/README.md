# Day 07 — Speed Typing and Parameterized Builds

## Objectives

Practised Ansible, Terraform, Kubernetes, Shell scripting, Jenkins and GitLab CI/CD.

## Tasks

### 1. Ansible
Created an Ansible playbook to install Nginx using the YUM package manager.

Validation:
- Ansible syntax check.

### 2. Terraform
Created an AWS EC2 resource definition using the AWS provider.

Validation:
- Terraform formatting.
- Terraform initialization with backend disabled.
- Terraform validation.

Note: The AMI is a placeholder. No AWS resources were created.

### 3. Kubernetes
Created an Nginx Deployment with two replicas.

Validation:
- Parsed the YAML locally using Python and PyYAML.
- No Kubernetes deployment was performed.

### 4. Shell
Created a Bash script to print the current date and system uptime.

Validation:
- Bash syntax check.
- Script execution.

### 5. Jenkins
Created a parameterized Jenkins pipeline using the `ENVIRONMENT` string parameter and `INSTITUTE_NAME` environment variable.

### 6. GitLab CI
Created a pipeline with `ENVIRONMENT` and `INSTITUTE_NAME` variables.

Validation:
- Parsed the GitLab YAML locally using PyYAML.

## Safety

No AWS infrastructure was provisioned. No Kubernetes resources were applied. Jenkins and GitLab pipelines were saved as configuration files and were not executed.

## Learning

Practised Infrastructure as Code, configuration management, Kubernetes Deployment structure, Linux scripting and parameterized CI/CD pipelines.
