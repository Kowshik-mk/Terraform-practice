terraform {
  required_providers {
    aws={
        source = "hashicorp/aws"
        version = ">=6.0"
    }
  }
}
provider "aws" {
  region="us-east-1"
}

variable "cidr_block_vpc" {
    description = "enter the cidrblock for vpc"
    type = list(string)
    default = [ "10.0.0.0/16","10.0.0.0/24","10.0.0.0/24","10.0.0.0/16"]
  
}

resource "aws_vpc" "demo" {
  cidr_block = var.cidr_block_vpc[0]
} 
