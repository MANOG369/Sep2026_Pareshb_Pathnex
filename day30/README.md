# Day 30 - Pathnex Final DevOps Project

## 1. Project Overview

This project integrates DevOps tools to prepare and document a deployment-ready Pathnex Flask application.

The project demonstrates infrastructure as code, containerization, orchestration, automation, CI/CD, security and monitoring.

## 2. Architecture

Developer
   |
   v
GitHub Repository
   |
   +----> Jenkins CI/CD
   |
   +----> GitLab CI/CD
   |
   v
Terraform
   |
   v
AWS Infrastructure
   |
   v
Docker - Flask Application
   |
   v
Kubernetes Deployment
   |
   +----> Helm
   |
   +----> NetworkPolicy
   |
   v
Prometheus
   |
   v
Grafana

Ansible prepares server prerequisites.

## 3. Technologies Used

| Technology | Purpose |
|---|---|
| Terraform | AWS infrastructure provisioning |
| AWS VPC | Network isolation |
| EC2 | Application server |
| RDS MySQL | Database |
| Docker | Application containerization |
| Flask | Python web application |
| Kubernetes | Container orchestration |
| Helm | Kubernetes package management |
| Ansible | Server configuration automation |
| Jenkins | CI/CD automation |
| GitLab CI | Automated pipeline |
| Prometheus | Metrics collection |
| Grafana | Monitoring dashboards |
| NetworkPolicy | Pod network security |
| GitHub | Source code management |

## 4. Project Structure

- ansible/ - server preparation playbook and inventory
- terraform/ - AWS infrastructure configuration
- docker/ - Flask application, Dockerfile and tests
- kubernetes/ - Deployment, Service and NetworkPolicy
- helm/ - reusable Kubernetes chart
- jenkins/ - Jenkins pipeline
- gitlab/ - GitLab CI pipeline
- monitoring/ - Prometheus and Grafana configuration
- docs/ - additional project documentation

## 5. Application

The Flask application responds to HTTP requests on port 5000.

Expected home page response:

Hello Pathnex

A unit test checks the HTTP status and response message.

## 6. Security

- RDS is configured for private access.
- Database access is restricted to the application security group.
- SSH access uses a configurable trusted CIDR.
- Kubernetes NetworkPolicy restricts application ingress to frontend pods.
- Database credentials are marked sensitive in Terraform variables.
- Never commit passwords, private keys or access tokens.

## 7. Validation

The following checks have been performed:

- Terraform initialization completed.
- Terraform validation passed.
- Terraform formatting completed.
- Ansible syntax check passed using the local inventory.
- Helm chart files created and inspected.
- Docker and Kubernetes configuration files created.

Further validation is required for Docker builds, unit test execution, Helm rendering, Kubernetes manifests and CI/CD pipeline execution.

## 8. Deployment Prerequisites

Before a real deployment:

1. Configure a valid regional AMI ID.
2. Supply database credentials securely.
3. Review AWS costs and security groups.
4. Replace the Docker Hub username placeholder.
5. Build and publish the Docker image.
6. Configure a Kubernetes cluster and compatible network plugin.
7. Install Helm and configure Jenkins/GitLab runners.
8. Configure Prometheus metrics instrumentation and Grafana services.
9. Configure required secrets and deployment approvals.

## 9. Cost and Deployment Safety

This submission was prepared without provisioning new AWS resources.

Terraform apply, Kubernetes deployment, Helm installation, Docker build/run and CI/CD execution have not been performed.

EC2, RDS, networking and other cloud resources may incur charges if deployed. Review costs before deployment.

The RDS configuration currently uses skip_final_snapshot = true. Change this and configure backups before any production deployment.

## 10. Known Limitations

- Docker image name is a placeholder.
- Flask does not yet expose the Prometheus /metrics endpoint.
- Prometheus and Grafana Kubernetes Services and full dashboard configuration remain to be completed.
- NetworkPolicy assumes frontend pods labelled app=pathnex-frontend.
- Helm templates have not been rendered or linted.
- Kubernetes manifests have not been applied.
- CI/CD pipelines have not been executed.

## 11. Final Learning Outcome

This project brings together infrastructure automation, application packaging, orchestration, security, monitoring and CI/CD into one documented DevOps project.

The configuration is prepared for further validation and deployment after the required infrastructure, credentials and tools are available.
