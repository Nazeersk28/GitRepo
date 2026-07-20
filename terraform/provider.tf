terraform {
  required_providers {
    aws = {
        required_version = ">= 0.12"
        source  = "hashicorp/aws"
    }
  }
}

provider "aws" {
  region = var.aws_region
}
