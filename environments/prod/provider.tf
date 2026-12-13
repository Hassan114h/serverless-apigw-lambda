terraform {
  required_version = ">= 1.15.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.7.0"
    }
  }

  backend "s3" {
    bucket       = "terraform-state-bucket-2123-h"  # the bucket created below
    key          = "terraform.tfstate"    # path inside the bucket
    region       = "eu-west-2"
    encrypt      = true
    use_lockfile = true   # enables local lock file
  }
}

provider "aws" {
  region = "eu-west-2"
}