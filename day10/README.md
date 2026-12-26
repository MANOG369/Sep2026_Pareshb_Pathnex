# Day 10 — Conditions, Route Table, Secret, Loops and Caching

## 1. Ansible — When Condition
- Created an Ansible playbook to install htop on RedHat-family operating systems.
- Used the `when` conditional statement.
- Validated playbook syntax.

## 2. Terraform — Route Table and Association
- Added AWS route table configuration.
- Configured a default IPv4 route through an Internet Gateway.
- Added route table and subnet association.
- No AWS resources deployed.

## 3. Kubernetes — Secret
- Created a Kubernetes Secret named `pathnex-secret`.
- Used Opaque Secret type.
- Added an example Base64-encoded password.
- Validated YAML syntax.
- No Kubernetes resources applied.

## 4. Shell — For Loop
- Created a Bash script to print numbers from 1 to 10.
- Validated shell syntax and executed the script.

## 5. Jenkins — Maven Dependency Caching
- Created Jenkins pipeline configuration.
- Studied Maven dependency caching.
- Identified the incorrect cache-check logic in the instructor example.
- Pipeline not executed.

## 6. GitLab CI — Dependency Caching
- Created GitLab CI configuration.
- Configured Maven dependency cache.
- Studied the Maven local repository path.
- Validated YAML syntax.
- Pipeline not executed.

## Important Learning Notes
- Ansible `when` executes tasks conditionally.
- Terraform route tables control network traffic.
- Kubernetes Secrets store sensitive configuration data; Base64 is not encryption.
- Shell loops automate repetitive tasks.
- Maven dependency caching improves build efficiency.
- Jenkins and GitLab can reuse downloaded dependencies.

## Safety
- No AWS resources created.
- No Terraform apply performed.
- No Kubernetes resources deployed.
- No Jenkins or GitLab pipeline executed.
- Example credentials are for learning only.
