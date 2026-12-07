module "frontend_s3" {
  source      = "./modules/frontend_s3"
  bucket_name = var.frontend_bucket_name
}

module "backend_ec2" {
  source              = "./modules/backend_ec2"
  project_prefix      = var.project_prefix
  instance_type       = var.instance_type
  allowed_ssh_cidr    = var.allowed_ssh_cidr
  ssh_public_key_path = var.ssh_public_key_path
  repo_url            = var.repo_url
  frontend_url        = module.frontend_s3.website_url
}
