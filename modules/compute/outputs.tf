
output "security_group_id" {
  description = "ID of the EC2 security group"
  value       = aws_security_group.web_sg.id
}

output "ec2_instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.web_server.id
}

output "elastic_ip" {
  description = "Elastic IP address"
  value       = aws_eip.web_server.public_ip
}

output "application_url" {
  description = "Application URL"
  value       = "http://${aws_eip.web_server.public_ip}"
}

output "iam_role_name" {
  description = "EC2 IAM role name"
  value       = aws_iam_role.ec2_role.name
}
