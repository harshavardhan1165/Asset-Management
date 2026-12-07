variable "aws_region" {
  description = "AWS region for all resources"
  type        = string
  default     = "ap-south-1"
}

variable "project_prefix" {
  description = "Prefix for resource naming"
  type        = string
  default     = "devops-assign-tf"
}

variable "frontend_bucket_name" {
  description = "Globally unique S3 bucket name for the React frontend (must start with devops-assign-tf-)"
  type        = string

  validation {
    condition     = startswith(var.frontend_bucket_name, "devops-assign-tf-")
    error_message = "frontend_bucket_name must start with 'devops-assign-tf-' to match the least-privilege IAM policy."
  }
}

variable "instance_type" {
  description = "EC2 instance type for backend API and MongoDB"
  type        = string
  default     = "t3.micro"
}

variable "allowed_ssh_cidr" {
  description = "Your personal IPv4 CIDR allowed for SSH (e.g., 183.82.98.63/32)"
  type        = string

  validation {
    condition     = var.allowed_ssh_cidr != "0.0.0.0/0"
    error_message = "SSH must not be open to 0.0.0.0/0. Provide your personal /32 IPv4 address."
  }
}

variable "ssh_public_key_path" {
  description = "Local path to the SSH public key for EC2 access"
  type        = string
  default     = "~/.ssh/devops-assign-tf-key.pub"
}

variable "repo_url" {
  description = "GitHub repository URL cloned by EC2 user_data"
  type        = string
  default     = "https://github.com/harshavardhan1165/Asset-Management.git"
}
