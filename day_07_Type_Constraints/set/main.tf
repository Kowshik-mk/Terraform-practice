# Configure the AWS Provider to utilize the region defined by the region variable. Provision an S3 bucket and use the value of the environment variable as a mandatory prefix for the bucket name (e.g., dev-resource-name).
terraform {
  required_providers {
    aws={
        source = "hashicorp/aws"
        version = ">=6.0"
    }
  }
}
variable "region" {
    description = "value_for_provider_region"
    default =   "us-zero-1"
    validation {
      condition = contains(var.allowed_region,var.region)
      error_message = "enter the correct region"
    }
}

variable "environment" {
   description = "set the env variable"
   default = "dev"
}

variable "allowed_region" {
  default = ["us-east-1","us-west-1","us-west-2"]
  description = "allowed region "
  type = set(string)
}

provider "aws" {
  region=var.region
}

resource "aws_s3_bucket" "bucket" {
  bucket = "${var.environment}-resource-name"
  tags = {
    env= var.environment
    name= "demo-bucket"
  }
  
}