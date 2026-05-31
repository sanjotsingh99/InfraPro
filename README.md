# InfraPro - Infrastructure Automation on AWS

## Overview

InfraPro is a DevOps project that automates infrastructure provisioning and server configuration using Terraform, Ansible, Jenkins, and AWS.

## Architecture

Jenkins → Terraform → AWS EC2 → Ansible → Automated Server Configuration

## Technologies Used

* AWS EC2
* Terraform
* Ansible
* Jenkins
* AWS CLI
* Ubuntu WSL
* Linux

## Features

* Infrastructure as Code (IaC)
* Automated EC2 Provisioning
* Automated Server Configuration
* Apache Web Server Deployment
* Jenkins CI/CD Integration
* SSH-based Configuration Management

## Project Structure

Project_InfraPro/

├── main.tf

├── variables.tf

├── outputs.tf

├── deploy.sh

└── ansible/

```
└── developer.yml
```

## Execution

terraform init

terraform apply -auto-approve

terraform destroy -auto-approve

## Outcome

Successfully provisioned and configured AWS infrastructure using Terraform and Ansible with Jenkins automation.
