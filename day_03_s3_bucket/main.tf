 terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}
#creation of aws_s3_bucket


 resource "aws_s3_bucket" "Test-bucket"{
    bucket = "test-bucket1-kowshik"
    region = "us-east-1"
    force_destroy = "true"

    tags = {
        env = "test"
    }

 }