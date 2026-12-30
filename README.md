# AWS Infrastructure Automation Using Terraform & GitHub Actions

## 1. Project Overview

This project demonstrates the provisioning and management of AWS infrastructure using **Terraform Infrastructure as Code (IaC)** and automated deployment using **GitHub Actions CI/CD**.

The infrastructure is provisioned in AWS using reusable Terraform modules. GitHub Actions automates Terraform formatting, initialization, validation, planning, and deployment.

The project uses Amazon S3 for remote Terraform state storage and GitHub Actions with AWS IAM OpenID Connect (OIDC) authentication to securely access AWS resources.

## 2. Project Objectives

- Automate AWS infrastructure provisioning using Terraform.
- Implement reusable Terraform modules.
- Configure remote Terraform state using Amazon S3.
- Implement state locking to prevent concurrent state modifications.
- Automate Terraform workflows using GitHub Actions.
- Configure secure AWS authentication using GitHub OIDC.
- Deploy a web application on an Amazon EC2 instance.
- Follow infrastructure security best practices.

## 3. AWS Architecture

The project provisions the following AWS resources:

- Amazon VPC
- Two Public Subnets across two Availability Zones
- Internet Gateway
- Route Table and Route Table Associations
- Security Group
- Amazon EC2 Instance
- Elastic IP Address
- IAM Role and Instance Profile
- Amazon S3 Bucket for project storage
- Amazon S3 Bucket for Terraform remote state

### Network Configuration

| Component | Configuration |
|---|---|
| AWS Region | us-east-1 |
| VPC CIDR | 10.0.0.0/16 |
| Public Subnet 1 | 10.0.1.0/24 |
| Public Subnet 2 | 10.0.2.0/24 |
| Availability Zones | us-east-1a, us-east-1b |
| EC2 Instance Type | t3.micro |
| Web Server | Nginx |

## 4. Technology Stack

| Technology | Purpose |
|---|---|
| Terraform | Infrastructure as Code |
| Amazon Web Services | Cloud infrastructure |
| Amazon EC2 | Compute instance |
| Amazon VPC | Network isolation |
| Amazon S3 | Object storage and remote state |
| AWS IAM | Identity and access management |
| GitHub | Source code management |
| GitHub Actions | CI/CD automation |
| AWS OIDC | Secure GitHub-to-AWS authentication |
| Nginx | Web server |

## 5. Project Structure

```text
project-03-terraform-aws/
│
├── bootstrap/
│
├── modules/
│   ├── networking/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   │
│   └── compute/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
│
├── .github/
│   └── workflows/
│       └── terraform.yml
│
├── main.tf
├── providers.tf
├── variables.tf
├── outputs.tf
├── .gitignore
├── .terraform.lock.hcl
└── README.md
```

## 6. Terraform Modules

### Networking Module

The networking module provisions:

- VPC
- Public Subnets
- Internet Gateway
- Route Table
- Route Table Associations

### Compute Module

The compute module provisions:

- Security Group
- EC2 Instance
- IAM Role
- IAM Instance Profile
- Elastic IP
- Elastic IP Association

The EC2 instance uses User Data to install and configure Nginx automatically.

## 7. Remote State Management

Terraform remote state is stored in an Amazon S3 bucket.

**Backend configuration:**

| Setting | Value |
|---|---|
| Backend | Amazon S3 |
| Bucket | terraform-aws-project-738497419876-tfstate |
| State Key | project-03/terraform.tfstate |
| Region | us-east-1 |
| Encryption | Enabled |
| State Locking | S3 native lock file |

The backend uses `use_lockfile = true` to enable state locking.

S3 bucket versioning is enabled to support recovery of previous state versions.

Terraform state files are not committed to the GitHub repository.

## 8. GitHub Actions CI/CD Pipeline

The project uses GitHub Actions to automate Terraform execution whenever changes are pushed to the main branch.

### Pipeline Workflow

```text
GitHub Repository
       |
       v
GitHub Actions Trigger
       |
       v
Checkout Source Code
       |
       v
Configure AWS Credentials
       |
       v
Terraform Format Check
       |
       v
Terraform Init
       |
       v
Terraform Validate
       |
       v
Terraform Plan
       |
       v
Upload Plan Artifact
       |
       v
Production Environment Approval
       |
       v
Terraform Apply
       |
       v
AWS Infrastructure
```

### Pipeline Stages

1. **Checkout:** Retrieves the source code from GitHub.
2. **AWS Authentication:** Uses GitHub OIDC to authenticate with AWS.
3. **Format:** Checks Terraform formatting.
4. **Init:** Initializes Terraform and the remote backend.
5. **Validate:** Validates the Terraform configuration.
6. **Plan:** Generates an execution plan.
7. **Artifact:** Uploads the Terraform plan artifact.
8. **Approval:** Waits for manual approval through the production environment.
9. **Apply:** Applies the approved Terraform plan.

The workflow supports automatic execution on pushes to the `main` branch and manual execution through GitHub Actions.

## 9. Security Implementation

The project implements the following security measures:

- AWS credentials are not hardcoded in Terraform configuration files.
- GitHub Actions uses AWS OIDC authentication.
- IAM roles are used to control AWS access.
- EC2 uses an IAM instance profile.
- Security groups restrict inbound network access.
- SSH access is restricted to a configured source IP range.
- HTTP access is enabled for the web application.
- S3 public access is blocked.
- S3 bucket encryption is enabled.
- S3 versioning is enabled.
- Terraform state files are excluded from Git.

## 10. Deployment Instructions

### Prerequisites

Install the following tools:

- Terraform CLI
- AWS CLI
- Git
- GitHub account
- AWS account

### Step 1: Clone the Repository

```bash
git clone https://github.com/subaganesh1510/project-03-terraform-aws.git
```

```bash
cd project-03-terraform-aws
```

### Step 2: Configure AWS Credentials

Configure AWS CLI credentials locally using a suitable AWS identity.

```bash
aws configure
```

Do not commit AWS credentials or secret values to GitHub.

### Step 3: Configure Terraform Variables

Create a local `terraform.tfvars` file and provide the required values for the project variables.

Example:

```hcl
region              = "us-east-1"
environment         = "dev"
vpc_cidr            = "10.0.0.0/16"
public_subnet_1_cidr = "10.0.1.0/24"
public_subnet_2_cidr = "10.0.2.0/24"
instance_type       = "t3.micro"
ami_id              = "ami-03bb220679d2049ac"
key_name            = "Three-Tier-Web-Server-1"
ssh_cidr            = "YOUR_PUBLIC_IP/32"
```

Use values that match the Terraform variables and your AWS environment.

### Step 4: Initialize Terraform

```bash
terraform init
```

### Step 5: Validate Configuration

```bash
terraform fmt -check -recursive
terraform validate
```

### Step 6: Generate Terraform Plan

```bash
terraform plan
```

### Step 7: Deploy Infrastructure

For local deployment, after reviewing the plan:

```bash
terraform apply
```

Alternatively, use the configured GitHub Actions workflow to execute the deployment.

## 11. GitHub Repository

**Repository URL:**

https://github.com/subaganesh1510/project-03-terraform-aws

The repository contains Terraform configurations, reusable modules, GitHub Actions workflow, and project documentation.

## 12. Deployment Result

The Terraform infrastructure was provisioned successfully in AWS.

The GitHub Actions workflow completed the Terraform Plan and Apply jobs, including the production approval stage.

The EC2 instance is running, and its status checks passed.

**Application URL:**

`http://http://100.50.219.126/`

Replace `YOUR_ELASTIC_IP` with the actual Elastic IP address associated with the EC2 instance.

## 13. Terraform Plan Artifact

The Terraform execution plan is generated during the GitHub Actions workflow and uploaded as a workflow artifact.

**GitHub Actions:**

https://github.com/subaganesh1510/project-03-terraform-aws/actions

Open the relevant successful workflow run to access the available plan artifact.

## 14. Conclusion

This project demonstrates how AWS infrastructure can be provisioned and managed using Terraform and automated through GitHub Actions.

The implementation uses reusable modules, Amazon S3 remote state storage, state locking, IAM-based access control, and OIDC authentication.

The CI/CD pipeline provides an automated and approval-based approach to managing infrastructure changes, improving consistency, security, and maintainability.

---

**Project:** AWS Infrastructure Automation Using Terraform & GitHub Actions

**Repository:** https://github.com/subaganesh1510/project-03-terraform-aws
