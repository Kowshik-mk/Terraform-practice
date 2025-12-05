output "vpc_id_1" {
    description = "get the value of the vpc_id"
    value = aws_vpc.vpc.id
}

output "s3_bucket" {
    description="get the name of the bucket"
    value = aws_s3_bucket.s3_bucket.bucket
  
}