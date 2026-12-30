
output "vpc_id" {
  description = "ID of the created VPC"
  value       = module.networking.vpc_id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets"
  value = [
    module.networking.public_subnet_1_id,
    module.networking.public_subnet_2_id
  ]
}

output "ec2_instance_id" {
  description = "ID of the EC2 instance"
  value       = module.compute.ec2_instance_id
}

output "ec2_public_ip" {
  description = "Elastic IP of the EC2 instance"
  value       = module.compute.elastic_ip
}

output "application_url" {
  description = "URL of the deployed application"
  value       = module.compute.application_url
}

output "s3_bucket_name" {
  description = "Name of the S3 bucket"
  value       = aws_s3_bucket.project_bucket.bucket
}

output "iam_role_name" {
  description = "Name of the EC2 IAM role"
  value       = module.compute.iam_role_name
}

output "security_group_id" {
  description = "ID of the EC2 security group"
  value       = module.compute.security_group_id
}
