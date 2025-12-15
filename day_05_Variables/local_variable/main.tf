terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">6.0"
    }
  }
}

provider "aws" {
  region = var.region
}

variable "region" {
  default = "us-east-1"
  type    = string
}

variable "environment" {
  default = "dev"
  type    = string
}


locals {
  project_name = "demo"                                # constant
  common_tags  = {                                     # reusable tags
    Environment = var.environment
    Owner       = "kowshik"
    Project     = "Demo Project"
  }

  bucket_name  = "${var.environment}-demo-s3-bucket"   # computed name
  vpc_name     = "${var.environment}-vpc"
  instance_tag = "${var.environment}-demo-instance"
}

# ------------------------
# Resources
# ------------------------

resource "aws_vpc" "dev-vpc" {
  cidr_block = "10.0.0.0/24"

  tags = merge(
    local.common_tags,
    {
      Name = local.vpc_name
    }
  )
}

resource "aws_s3_bucket" "dev-s3" {
  bucket = local.bucket_name

  tags = merge(
    local.common_tags,
    {
      Name = local.bucket_name
    }
  )
}

resource "aws_instance" "dev-instance" {
  ami           = "resolve:ssm:/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
  instance_type = "t3.micro"

  tags = merge(
    local.common_tags,
    {
      Name = local.instance_tag
    }
  )
}
