terraform{
    required_providers{
        aws={
            source = "hashicorp/aws"
            version = "~> 6.0"
        }
    }
}


#configure the aws provider:

 provider "aws" {
    region = "us-east-1"
 }

 resource "aws_vpc" "vpc1"{
    cidr_block= "10.0.0.0/16"
 }