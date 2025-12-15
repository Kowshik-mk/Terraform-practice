terraform {
  required_providers {
    aws={
        source = "hashicorp/aws"
        version = ">=6.0"
    }
  }
}

provider "aws" {
  region=var.config.region
}

variable "config" {

description = "configuration for the task"
type = object({

  region = string
  count= number
  monitoring= bool
  instance_type= string
})

default = {
  region = "us-east-1"
  count= 2
  monitoring= true
  instance_type= "t2.micro"
}
}

resource "aws_instance" "demo" {
     ami= "ami-0fc5d935ebf8bc3bc"  # Example Amazon Linux 2 AMI
     instance_type = var.config.instance_type
     monitoring = var.config.monitoring
     count = var.config.count
}