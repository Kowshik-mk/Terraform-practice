resource "aws_s3_bucket" "s3_bucket" {

    bucket= "${var.environment}-demo-bucket"
    tags={
      Name= "my-bucket-01"
      Environment= var.environment
    }
    force_destroy = false    
}
resource "aws_vpc" "vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "${var.environment}-demo-vpc"
  }
}
