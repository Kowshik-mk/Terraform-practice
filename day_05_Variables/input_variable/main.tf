terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">6.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

variable "region" {
  default = "us-east-1"
  type    = string
}

variable "environment" {
  default = "dev"
  type    = string
}

resource "aws_vpc" "dev-vpc" {
  cidr_block = "10.0.0.0/24"
  tags = {
    env  = var.environment
    name = "${var.environment}-vpc"
  }
}
resource "aws_s3_bucket" "dev-s3" {
  bucket = "${var.environment}-s3-bucket"
  tags = {
    env = var.environment
  }
}
resource "aws_instance" "dev-instance" {
  ami           = "resolve:ssm:/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
  instance_type = "t3.micro"

  tags = {
    Name = "${var.environment}-demo-instance"
  }
}
