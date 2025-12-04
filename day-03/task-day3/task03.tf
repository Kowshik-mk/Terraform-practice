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

# Creating VPC
resource "aws_vpc" "demo" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "demo-vpc"
  }
}

# Creating S3 bucket (implicit dependency by tag)
resource "aws_s3_bucket" "demo" {
  bucket        = "task03-bucket-kowshik"
  force_destroy = true

  tags = {
    name   = "task-bucket"
    env    = "test"
    vpc_id = aws_vpc.demo.id
  }
}
