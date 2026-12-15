# Day 03 – Users, Security Groups, Environment Variables and NodeJS CI/CD

## Overview

Day 03 focuses on Linux user management, AWS Security Groups, Kubernetes environment variables, shell scripting, Jenkins pipelines and GitLab CI/CD.

## 1. Ansible – Create Linux User

**File:** `ansible/create-user.yml`

### Objective
Create a Linux user named `pathnex-admin` with `/bin/bash` as the default shell.

### Playbook
```yaml
---
- name: Create Pathnex user
  hosts: all
  become: yes

  tasks:
    - name: Create user pathnex-admin
      user:
        name: pathnex-admin
        shell: /bin/bash
```

### Explanation
- `hosts: all` – Targets all hosts in the Ansible inventory.
- `become: yes` – Runs tasks with elevated privileges.
- `user` – Ansible module for Linux user management.
- `name` – Specifies the username.
- `shell` – Sets the user's default login shell.

### Validation
```bash
ansible-playbook --syntax-check day03/ansible/create-user.yml
```

Result: Syntax check passed. Inventory warnings appeared because no inventory was supplied.

## 2. Terraform – AWS Security Group and EC2

**File:** `terraform/main.tf`

### Objective
Create an AWS Security Group allowing SSH traffic and an EC2 instance.

### Terraform Configuration
```hcl
provider "aws" {
  region = "us-east-1"
}

resource "aws_security_group" "PathnexSG" {
  name        = "PathnexSG"
  description = "Pathnex SG for SSH"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "PathnexEC2" {
  ami                    = "ami-0abcd1234abcd1234"
  instance_type          = "r6i.4xlarge"
  vpc_security_group_ids = [aws_security_group.PathnexSG.id]

  tags = {
    Name = "Pathnex-EC2"
  }
}
```

### Explanation
- `provider` – Configures the AWS provider.
- `region` – Specifies the AWS region.
- `aws_security_group` – Creates a Security Group.
- `ingress` – Defines incoming network traffic.
- `from_port` and `to_port` – Specify SSH port 22.
- `cidr_blocks` – Allows SSH from all IPv4 addresses.
- `aws_instance` – Defines an EC2 instance.
- `ami` – Specifies the machine image.
- `instance_type` – Specifies the EC2 instance size.
- `tags` – Adds a name to the EC2 resource.

### Validation
```bash
terraform fmt
terraform init
terraform validate
```

Result: Terraform initialized successfully and configuration validation passed.

**Safety note:** The AMI ID is a placeholder. `r6i.4xlarge` is an expensive instance type, and `0.0.0.0/0` exposes SSH to the internet. No AWS resources were created.

## 3. Kubernetes – Environment Variables

**File:** `kubernetes/env-pod.yaml`

### Objective
Create a Pod using the nginx image and define an environment variable.

### Kubernetes Manifest
```yaml
apiVersion: v1
kind: Pod
metadata:
  name: pathnex-env-pod
spec:
  containers:
    - name: app
      image: nginx
      env:
        - name: APP_ENV
          value: "production"
```

### Explanation
- `apiVersion: v1` – Kubernetes API version.
- `kind: Pod` – Defines a Pod resource.
- `metadata.name` – Pod name.
- `containers` – Defines containers inside the Pod.
- `image: nginx` – Uses the nginx container image.
- `env` – Defines environment variables.
- `APP_ENV` – Environment variable name.
- `production` – Environment variable value.

### Validation
```bash
python3 -c "import yaml; yaml.safe_load(open('day03/kubernetes/env-pod.yaml')); print('Kubernetes YAML is valid')"
kubectl version --client
kubectl config current-context
```

Result: YAML syntax validation passed and kubectl client was available. No Kubernetes cluster context was configured, so the Pod was not deployed.

## 4. Shell Scripting – Check File Exists

**File:** `shell/check-file.sh`

### Objective
Check whether `/tmp/pathnex.txt` exists.

### Shell Script
```bash
#!/bin/bash

FILE="/tmp/pathnex.txt"

if [ -f "$FILE" ]; then
  echo "File exists"
else
  echo "File does not exist"
fi
```

### Explanation
- `#!/bin/bash` – Uses Bash to execute the script.
- `FILE` – Stores the file path.
- `-f` – Checks whether the file exists and is a regular file.
- `if/else` – Executes different commands based on the condition.
- `echo` – Displays the result.

### Execution
```bash
chmod +x day03/shell/check-file.sh
bash -n day03/shell/check-file.sh
./day03/shell/check-file.sh
touch /tmp/pathnex.txt
./day03/shell/check-file.sh
rm -f /tmp/pathnex.txt
```

Expected results:
- Before creating the file: `File does not exist`
- After creating the file: `File exists`

## 5. Jenkins – NodeJS CI/CD Pipeline

**File:** `jenkins/Jenkinsfile`

### Objective
Create a Jenkins pipeline to checkout, install dependencies, run tests and build a NodeJS application.

### Pipeline
```groovy
pipeline {
    agent any
    tools {
        nodejs 'NodeJS-16'
    }
    stages {
        stage('Checkout') {
            steps {
                git url: 'https://github.com/Pathnex/sample-node-app.git'
            }
        }
        stage('Install Dependencies') {
            steps {
                sh 'npm install'
            }
        }
        stage('Run Tests') {
            steps {
                sh 'npm test'
            }
        }
        stage('Build') {
            steps {
                sh 'npm run build'
            }
        }
    }
}
```

### Explanation
- `pipeline` – Defines the Jenkins pipeline.
- `agent any` – Runs on any available Jenkins agent.
- `tools` – Configures the NodeJS installation.
- `Checkout` – Downloads source code.
- `Install Dependencies` – Installs npm packages.
- `Run Tests` – Executes application tests.
- `Build` – Builds the application.

Note: Jenkins must have the NodeJS plugin and a configured installation named `NodeJS-16`.

## 6. GitLab CI/CD – NodeJS Pipeline

**File:** `gitlab/.gitlab-ci.yml`

### Objective
Create three CI/CD stages: install, test and build.

### Pipeline
```yaml
stages:
  - install
  - test
  - build

node-install:
  stage: install
  image: node:16
  script:
    - git clone https://github.com/Pathnex/sample-node-app.git
    - cd sample-node-app
    - npm install

node-test:
  stage: test
  image: node:16
  script:
    - cd sample-node-app
    - npm test

node-build:
  stage: build
  image: node:16
  script:
    - cd sample-node-app
    - npm run build
```

### Explanation
- `stages` – Defines pipeline execution order.
- `image: node:16` – Uses the NodeJS 16 container image.
- `node-install` – Clones the repository and installs dependencies.
- `node-test` – Runs application tests.
- `node-build` – Builds the application.

Note: GitLab jobs normally use separate workspaces. The test and build jobs need the source code made available through artifacts or a fresh checkout/clone. The instructor's original example is preserved here.

## 7. Day 03 Validation Summary

| Task | Validation | Result |
|---|---|---|
| Ansible | Syntax check | Passed with inventory warnings |
| Terraform | Init | Passed |
| Terraform | Validate | Passed |
| Kubernetes | Python YAML validation | Passed |
| Kubernetes | Cluster connection | Not configured |
| Shell | Syntax and execution | Verify terminal output |
| Jenkins | Pipeline file | Created |
| GitLab | CI configuration | Created; workspace caveat noted |

## 8. Important Learning Points

1. Ansible automates Linux user management.
2. Terraform defines AWS infrastructure as code.
3. Security Groups control incoming and outgoing traffic.
4. Kubernetes environment variables configure containers.
5. Shell scripts automate file checks and system tasks.
6. Jenkins automates application build and testing.
7. GitLab CI/CD organizes work into pipeline stages.

## 9. Safety and Cost Notes

- No AWS infrastructure was deployed.
- Terraform `apply` was intentionally not executed.
- The EC2 instance type in the assignment can incur significant charges.
- SSH access from `0.0.0.0/0` is not recommended for production.
- No Kubernetes Pod was deployed because no cluster context was configured.

## 10. Git Commands

```bash
git status
git add day03/
git diff --cached --check
git diff --cached --stat
git commit -m "Complete Day 03 users security groups and environment variables"
git push -u origin day03
```

## Conclusion

Day 03 covers essential DevOps practices using Ansible, Terraform, Kubernetes, Shell Scripting, Jenkins and GitLab CI/CD. The configuration files were created and the available local validations were performed without provisioning paid cloud infrastructure.
