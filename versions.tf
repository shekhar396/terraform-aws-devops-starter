# This file pins Terraform and provider versions so every contributor uses a
# predictable toolchain across local development and CI/CD pipelines.
terraform {
  required_version = ">= 1.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}
