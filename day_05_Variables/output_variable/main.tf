terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_vpc" "name" {
  cidr_block = "10.0.0.0/24"
}

resource "aws_s3_bucket" "S3" {
  bucket = "dev-env-kowshik"
}

output "vpc_id" {
  value = aws_vpc.name.id
}

output "s3_name" {
    value = aws_s3_bucket.S3.bucket
  
}
