terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~>6.0" 
    }
  }
  backend "s3" {
    bucket       = "kowshik-practice-demo-remote-state-storage"
    key          = "dev/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
    encrypt      = true
  }
}
provider "aws" {
  region = "us-east-1"
}

resource "aws_vpc" "test" {
  cidr_block = "10.0.0.0/16"
}