#Task: Provision an AWS Security Group and define a single ingress rule. Extract the required parameters (start port, protocol, end port) for the rule by referencing the elements of the ingress_values tuple sequentially.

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
variable "ingress_var" {
    description = "tags for ingress rule"
    type = tuple([ number,string,number ])
    default = [ 443,"tcp",443 ]
  
}

resource "aws_security_group" "demo-sg" {
    name = "demo-sg"
}

resource "aws_vpc_security_group_ingress_rule" "name" {
       cidr_ipv4 =  "0.0.0.0/0"
       security_group_id = aws_security_group.demo-sg.id
       from_port = var.ingress_var[0]
       ip_protocol = var.ingress_var[1]
       to_port = var.ingress_var[2]
}