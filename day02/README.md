# Day 02 — Services and Tags

## Overview

This directory contains my Day 02 DevOps practical assignments using Ansible, Terraform, Kubernetes, Shell Scripting, Jenkins and GitLab CI/CD.

## Tools Used

- Ansible
- Terraform
- Kubernetes (kubectl)
- Linux Shell
- Jenkins Pipeline
- GitLab CI/CD
- Python YAML validation

## 1. Ansible — Install and Start Nginx

**File:** `ansible/install-nginx.yml`

Tasks:
- Install Nginx using the yum module.
- Start the Nginx service.
- Enable Nginx at system startup.

## 2. Terraform — EC2 Instance with Tags

**File:** `terraform/main.tf`

Configured:
- AWS provider region: us-east-1
- Instance type: r5.2xlarge
- Name tag: Pathnex-Server
- Environment tag: Training
- Owner tag: PathnexStudent

**Safety:** Terraform formatting and validation only. No AWS infrastructure was created. The supplied AMI is a placeholder and the specified instance type can incur significant costs.

## 3. Kubernetes — Deployment

**File:** `kubernetes/deployment.yaml`

Configured:
- Deployment name: pathnex-deployment
- Replicas: 2
- Container image: nginx
- Container port: 80

Validation result: PASS

Live deployment was not performed because no Kubernetes cluster or kubeconfig was available.

## 4. Shell Scripting — Disk Usage

**File:** `shell/disk-usage.sh`

Command used:

```bash
#!/bin/bash
df -h
```

Execution result: PASS

The script displayed filesystem disk usage in human-readable format.

## 5. Jenkins — Maven Pipeline

**File:** `jenkins/Jenkinsfile`

Pipeline stages:
1. Checkout
2. Compile
3. Test
4. Package

The pipeline file was created and inspected. Jenkins execution was not performed because Java and Maven were not installed on the EC2 environment.

The Jenkins agent must have the configured tools `JDK-17` and `Maven-3.8.1`.

## 6. GitLab CI/CD — Maven Pipeline

**File:** `gitlab/.gitlab-ci.yml`

Pipeline stages:
1. Build
2. Test
3. Package

YAML validation result: PASS

**Known limitation:** The original instructor pipeline clones the repository only in the build job. GitLab jobs use separate workspaces, so the test and package jobs will not automatically have the cloned project directory. Artifacts or a shared checkout approach are needed to correct this.

## Validation Summary

| Practical | Result |
|---|---|
| Ansible | File created; execution not confirmed |
| Terraform | Configuration created; apply not performed |
| Kubernetes | YAML validation PASS |
| Shell | Execution PASS |
| Jenkins | Pipeline file created; execution not performed |
| GitLab | YAML validation PASS |

## Troubleshooting and Safety

- kubectl was installed successfully (v1.37.4).
- No Kubernetes cluster context was configured.
- AWS EKS listing was denied due to missing IAM permission.
- Java and Maven were unavailable on the EC2 instance.
- EC2 root disk usage reached approximately 91%.
- No paid AWS resources were created.

## Conclusion

Day 02 practical files were created and the available local validations were completed. Live Kubernetes, Jenkins and GitLab pipeline execution remains pending where the required environments are unavailable.

No Terraform infrastructure was deployed to avoid unexpected AWS costs.
