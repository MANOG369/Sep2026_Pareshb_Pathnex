# Day 06 – Debug Day

## Objective

Learn how to identify, troubleshoot and fix broken DevOps configuration files and pipelines.

## 1. Ansible
- Fixed YAML syntax errors.
- Corrected playbook name, hosts and become fields.
- Corrected task module indentation.
- Validated inventory and playbook syntax.

## 2. Terraform
- Fixed instance_type string quotation.
- Corrected tags map syntax.
- Checked Terraform formatting and configuration.
- No AWS resources provisioned.

## 3. Kubernetes
- Corrected apiVersion and kind.
- Fixed metadata and spec syntax.
- Corrected container name and image fields.
- Validated YAML offline.

## 4. Jenkins
- Reviewed Checkout, Build and Test stages.
- Added clear failure messages.
- Reviewed shell exit-code handling.

## 5. GitLab CI
- Reviewed build and test stages.
- Fixed independent job workspace issue by cloning in each job.
- Added explicit error handling.

## Safety
- No Terraform apply.
- No new AWS EC2 resources.
- No Kubernetes deployment.
- No destructive cleanup.

## Learning Outcome
Practiced troubleshooting YAML, HCL, Ansible, Kubernetes and CI/CD pipeline errors.
