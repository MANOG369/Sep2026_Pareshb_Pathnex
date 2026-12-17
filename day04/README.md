# Day 04 – Pathnex DevOps Tasks

## Overview

This directory contains the Day 04 DevOps practical tasks covering Ansible, Terraform, Kubernetes, Jenkins, and GitLab CI/CD.

## 1. Ansible – Install Multiple Packages

**File:** `ansible/install-packages.yml`

- Uses Ansible to install Git and Wget.
- Uses `hosts: all` to target all configured inventory hosts.
- Uses `become: yes` to execute tasks with elevated privileges.
- Uses `state: present` to ensure the packages are installed.

**Validation:**

```bash
ansible-playbook --syntax-check day04/ansible/install-packages.yml
```

## 2. Terraform – EC2 with Key Pair

**File:** `terraform/main.tf`

- Configures the AWS provider in `us-east-1`.
- Creates an AWS key pair.
- References the key pair in an EC2 instance.
- Uses the `c6i.8xlarge` instance type.
- Adds the Name tag `Pathnex-EC2`.

**Validation:**

```bash
cd day04/terraform
terraform fmt
terraform init -backend=false
terraform validate
```

**Important:** The instructor-provided AMI and public key are placeholders. Replace them with valid values before deployment. No `terraform apply` was performed because the requested EC2 instance type can incur significant AWS charges.

## 3. Kubernetes – Create ClusterIP Service

**File:** `kubernetes/service.yaml`

- Creates a Kubernetes Service named `pathnex-service`.
- Selects Pods with the label `app: pathnex-app`.
- Exposes Service port 80.
- Forwards traffic to target port 80.
- Uses the default Service type, ClusterIP.

**Validation:**

```bash
python3 -c "import yaml; yaml.safe_load(open('day04/kubernetes/service.yaml')); print('Kubernetes YAML syntax is valid')"
```

**Note:** YAML syntax validation passed. A Kubernetes cluster was not configured, so the Service was not deployed.

## 4. Jenkins – Parallel Build and Test

**File:** `jenkins/Jenkinsfile`

- Uses a declarative Jenkins pipeline.
- Defines a parallel execution stage.
- Runs Maven compile and Maven test commands in separate stages.

Commands used:

```bash
mvn clean compile
mvn test
```

**Note:** Both stages share the Jenkins workspace. Running them simultaneously may cause conflicts because `mvn clean compile` can delete files while `mvn test` is running. This is a learning example; production pipelines should use isolated workspaces or sequential stages.

## 5. GitLab CI – Parallel Jobs

**File:** `gitlab/.gitlab-ci.yml`

- Uses the Maven Docker image.
- Defines Maven build and test jobs.
- Clones the sample Java application in the build job.
- Uses the `parallel` keyword.

**Important:** GitLab jobs normally run in separate environments. The test job cannot automatically access the folder cloned by the build job. It needs its own clone or artifacts from the build job. Also, `parallel: 1` creates one job instance; it does not make the job run concurrently with another job.

## Directory Structure

```text
day04/
├── README.md
├── ansible/
│   └── install-packages.yml
├── terraform/
│   └── main.tf
├── kubernetes/
│   └── service.yaml
├── jenkins/
│   └── Jenkinsfile
└── gitlab/
    └── .gitlab-ci.yml
```

## Learning Outcomes

- Understanding Ansible package installation.
- Understanding Terraform AWS key pair and EC2 resources.
- Understanding Kubernetes ClusterIP Services and selectors.
- Understanding parallel execution in Jenkins.
- Understanding parallel jobs in GitLab CI/CD.
- Practising YAML and Terraform validation.

## Practical Status

- Ansible: Playbook prepared; syntax validation pending.
- Terraform: Configuration prepared; deployment not performed.
- Kubernetes: YAML syntax validation passed; cluster deployment not performed.
- Jenkins: Pipeline prepared; execution pending.
- GitLab CI: Pipeline prepared; execution pending.

## Cost and Safety

No new AWS infrastructure was deployed for this practical. The Terraform EC2 resource uses `c6i.8xlarge`, which can be expensive. Always check pricing and obtain approval before provisioning resources.

---

**Repository:** Sep2026_Pareshb_Pathnex
**Assignment:** Day 04 – DevOps Practical
