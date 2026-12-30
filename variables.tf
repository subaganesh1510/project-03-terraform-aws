
variable "project_name" {
  description = "Name of the AWS Terraform project"
  type        = string
  default     = "terraform-aws-project"
}

variable "region" {
  description = "AWS region for infrastructure deployment"
  type        = string
  default     = "us-east-1"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_1_cidr" {
  description = "CIDR block for public subnet 1"
  type        = string
  default     = "10.0.1.0/24"
}

variable "public_subnet_2_cidr" {
  description = "CIDR block for public subnet 2"
  type        = string
  default     = "10.0.2.0/24"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}



variable "ami_id" {
  description = "Amazon Linux 2023 AMI ID for us-east-1"
  type        = string
}

variable "key_name" {
  description = "Existing AWS EC2 key pair name"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "Development"
}


variable "ssh_cidr" {
  description = "Public IP CIDR allowed for SSH access"
  type        = string
}