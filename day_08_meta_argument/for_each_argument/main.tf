#You run 3 microservices, each with different instance types.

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

/*variable "instance_types" {
   description = "instance_type for different microservices"
   type = map(string)
   default = {
     "payment"= "t2.micro"
     "logging"= "t3.micro"
     "auth"="t4g.micro"
   }  
}
resource "aws_instance" "web_app" {
    ami= "ami-0fa3fe0fa7920f68e"
    for_each =   var.instance_types
    instance_type= each.value

    tags = {
      Name= each.key
      Environment= "dev"
    }
}

variable "sg_port" {
  description = "this is for sg-port"
  type = map(number)
  default = {
    "dev" = 22
    "qa"=8080
    "prod"=443
  }
}
resource "aws_security_group" "web_app_sg" {
      for_each = var.sg_port
      name = "${each.key}-sg"

      ingress{
        from_port = each.value
        to_port = each.value
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
      }

      egress{
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
      }
}
*/

#Create two S3 buckets using a single resource block with for_each

variable "s3_bucket_names" {

    description = "bucket_names"
    type = set(string)
    default = [ 
        "my-bucket-demo-unique-0010","my-bucket-demo-unique-0011" ]
}
resource "aws_s3_bucket" "bucket" {
    for_each = var.s3_bucket_names
    bucket = each.value
}