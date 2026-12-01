
# Day 29 – Final Project Setup and Configuration

## Overview
This practical combines Ansible, Terraform, Kubernetes, and Docker for a multi-tier application setup.

## 1. Ansible – Complete Deployment Setup
File: `ansible/deploy.yml`

- Deployment command uses Docker Compose.
- Syntax validation: `ansible-playbook --syntax-check deploy.yml`
- Result: Passed.
- Inventory warnings appeared because no inventory was configured.
- Playbook was not executed because Docker deployment was not required.

## 2. Terraform – Multi-Tier Application
File: `terraform/main.tf`

Resources:
- AWS VPC
- AWS EC2 instance

Validation findings:
- `aws_subnet.pathnex_subnet` is not declared.
- `aws_security_group.pathnex_sg` is not declared.
- AMI ID is a placeholder and must be verified for the target region.

The original instructor configuration was preserved.

No `terraform apply` was executed. The configured `t2.medium` instance could incur AWS charges.

## 3. Kubernetes – Full Application Stack
File: `kubernetes/deployment.yaml`

Resources:
- Deployment: `pathnex-app`
- Replicas: 2
- Container image: Nginx
- Service: `pathnex-service`
- Service port: 80

Validation: Python YAML syntax check passed.

No Kubernetes resources were deployed.

## 4. Docker – Security and Cleanup
File: `docker/Dockerfile`

- Uses Nginx base image.
- Creates `pathnexuser`.
- Switches to the non-root user.

Note: Additional permissions and Nginx configuration may be required for a successful non-root runtime.

## 5. Docker Compose – Final Project
File: `docker/docker-compose.yml`

Services:
- Frontend: Nginx, port 80
- Backend: build from `./backend`, port 5000
- Database: MySQL 8

Validation: Python YAML syntax check passed.

Limitations:
- The `./backend` directory and its Dockerfile/application are not included yet.
- `MYSQL_ROOT_PASSWORD: root` is an insecure classroom example and must be replaced with a securely managed secret before production use.

## 6. Docker Cleanup Commands
Instructor commands reviewed:
- `docker container prune`
- `docker image prune`
- `docker volume prune`
- `docker network prune`
- `docker system prune -a`

These commands were not executed to protect existing Docker resources.

## 7. Safety and Cost Notes
- No Terraform apply.
- No AWS resources created.
- No Kubernetes deployment.
- No Docker Compose deployment.
- No Docker cleanup commands executed.
- Practical files were validated locally where possible.

## Conclusion
Day 29 configuration files were created and checked. Known configuration gaps and safety limitations were documented without provisioning billable infrastructure.
