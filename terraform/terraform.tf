terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.59.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

terraform {
  backend "s3" {
    bucket = "babu-gitops-tfstate-867982505267-us-east-1"
    key    = "s3-backend"
    region = "us-east-1"
  }
}
