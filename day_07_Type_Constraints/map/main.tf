#Task: Provision an AWS resource (such as a VPC). Apply all defined metadata simultaneously by setting the resource's tags argument equal to the entire tags map variable. Ensure that the resource name derived from the map (tags["Name"]) is displayed as an output.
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
variable "tags" {
    description = "this is the tag value for vpc"
    type = map(string)
    default = {
      environment = "dev"
      Name="demo_vpc1"
      created_by="terraform"
    }
  
}
resource "aws_vpc" "demo" {
   cidr_block="10.0.0.0/16"

   tags= var.tags
}