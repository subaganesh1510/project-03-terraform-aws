
# Get AWS account information
data "aws_caller_identity" "current" {}

# Get current public IP for SSH access
data "http" "my_ip" {
  url = "https://checkip.amazonaws.com"
}

# Networking Module
module "networking" {
  source = "./modules/networking"

  project_name         = var.project_name
  vpc_cidr             = var.vpc_cidr
  public_subnet_1_cidr = var.public_subnet_1_cidr
  public_subnet_2_cidr = var.public_subnet_2_cidr
}

# Compute Module
module "compute" {
  source = "./modules/compute"

  project_name     = var.project_name
  environment      = var.environment
  vpc_id           = module.networking.vpc_id
  public_subnet_id = module.networking.public_subnet_1_id
  ami_id           = var.ami_id
  instance_type    = var.instance_type
  key_name         = var.key_name
  ssh_cidr         = "${chomp(data.http.my_ip.response_body)}/32"
}

# Create project S3 bucket
resource "aws_s3_bucket" "project_bucket" {
  bucket = "${var.project_name}-${data.aws_caller_identity.current.account_id}-storage"

  tags = {
    Name        = "${var.project_name}-bucket"
    Environment = var.environment
  }
}

# Enable S3 versioning
resource "aws_s3_bucket_versioning" "project_bucket" {
  bucket = aws_s3_bucket.project_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

# Enable S3 encryption
resource "aws_s3_bucket_server_side_encryption_configuration" "project_bucket" {
  bucket = aws_s3_bucket.project_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# Block public access
resource "aws_s3_bucket_public_access_block" "project_bucket" {
  bucket = aws_s3_bucket.project_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
