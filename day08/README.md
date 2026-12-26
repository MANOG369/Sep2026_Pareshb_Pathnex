
# Day 08 — Variables, VPC, Probes, Loops

## Objectives

Practised Ansible variables, Terraform VPC and subnet,
Kubernetes health probes, Shell loops, Jenkins conditional
stages and GitLab conditional jobs.

## Tasks

### 1. Ansible
Created a playbook to install tree, unzip and vim using a variable.

Validation:
- Ansible syntax check.
- No package installation performed.

### 2. Terraform
Created AWS VPC and subnet resource definitions.

Validation:
- Terraform formatting.
- Terraform initialization with backend disabled.
- Terraform validation.

Note: No AWS resources were created.

### 3. Kubernetes
Created an Nginx Pod with liveness and readiness probes.

Validation:
- YAML parsing.
- Kubernetes client-side dry-run.

### 4. Shell
Created a Bash script to loop through Pathnex, DevOps and Training.

Validation:
- Bash syntax check.
- Script execution.

### 5. Jenkins
Created a declarative pipeline with conditional Build and Deploy stages.

### 6. GitLab CI
Created conditional Build and Deploy jobs.

Validation:
- YAML parsing.

## Safety

No AWS infrastructure was provisioned.
No remote deployments were performed.
Kubernetes testing, if performed, was limited to local Docker Desktop.

## Learning

Practised variables, cloud network architecture, container health
checks, Bash loops and conditional CI/CD execution.
