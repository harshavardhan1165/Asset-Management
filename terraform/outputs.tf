output "frontend_bucket_name" {
  description = "Name of the S3 bucket hosting the React frontend"
  value       = module.frontend_s3.bucket_name
}

output "frontend_website_url" {
  description = "Public HTTP URL of the S3 static website"
  value       = module.frontend_s3.website_url
}

output "backend_public_ip" {
  description = "Public IPv4 address of the EC2 backend server"
  value       = module.backend_ec2.public_ip
}

output "backend_api_url" {
  description = "Base API URL proxied by Nginx on port 80"
  value       = "http://${module.backend_ec2.public_ip}/api"
}

output "ssh_command" {
  description = "SSH command to inspect the EC2 backend"
  value       = "ssh -i ~/.ssh/devops-assign-tf-key ubuntu@${module.backend_ec2.public_ip}"
}
