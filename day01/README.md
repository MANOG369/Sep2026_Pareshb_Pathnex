# Day 01 — DevOps Basics

## Objective
Practice basic DevOps tasks using Ansible, Terraform,
Kubernetes, Shell scripting, Jenkins, and GitLab CI.

## 1. Ansible — Install Nginx
- Created install-nginx.yml.
- Created localhost inventory.
- Checked playbook syntax.
- Successfully ran the Ansible playbook.
- Verified Nginx package installation.
- Started Nginx manually using systemctl.
- Verified HTTP response using curl (HTTP 200).

## 2. Terraform — AWS EC2
- Created main.tf using the instructor's configuration.
- Configured AWS provider region us-east-1.
- Ran terraform fmt.
- Ran terraform init successfully.
- Ran terraform validate successfully.
- Did not run terraform plan or apply.
- No AWS resources were created.
- AMI ID is the instructor's placeholder.
- Instance type c5.xlarge may incur significant cost.

## 3. Kubernetes — Nginx Pod
- Created nginx-pod.yaml.
- Configured Pod name pathnex-pod.
- Configured nginx:latest container.
- Parsed YAML successfully using Python PyYAML.
- Did not deploy because kubectl and a Kubernetes cluster
  are unavailable.

## 4. Shell Scripting
- Created system-info.sh.
- Made the script executable.
- Executed the script successfully.
- Displayed current date and hostname.

## 5. Jenkins
- Created Jenkinsfile.
- Configured Checkout and List Files stages.
- Verified important pipeline instructions.
- Jenkins is not installed, so the pipeline was not executed.

## 6. GitLab CI
- Created .gitlab-ci.yml.
- Configured checkout stage and git-checkout job.
- Parsed YAML successfully using Python PyYAML.
- No GitLab Runner was configured, so the pipeline was
  not executed.

## Safety and Validation
- No AWS infrastructure was provisioned.
- Terraform apply was not run.
- Kubernetes resources were not deployed.
- External CI/CD pipelines were not executed.

## Learning Outcome
Practiced basic configuration, syntax validation,
command execution, and troubleshooting across six
DevOps tools.
