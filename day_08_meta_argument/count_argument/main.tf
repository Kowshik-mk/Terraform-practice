terraform {
  required_providers {
    aws={
        source = "hashicorp/aws"
        version = ">=6.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

variable "tags_s3" {
    description = "value for s3_tags"
    type = map(string) 
    default = {
      "environment" = "dev"
      "name"= "kowshik_bucket"
    }
}

variable "bucket_name" {
    description = "this for multiple bucket name"
    type = list(string)
    default = [ "my-unique-bucket-001","my-unique-bucket-002","my-unique-bucket-003" ]
  
}

resource "aws_s3_bucket" "demo-bucket" {
    count = 3
    bucket= var.bucket_name[count.index]
    tags=  var.tags_s3
}