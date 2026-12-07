provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "AssetFlow"
      ManagedBy   = "Terraform"
      Environment = "Assignment2"
    }
  }
}
