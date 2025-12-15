resource "aws_instance" "demo-instance" {
    count = 3
    ami = "0ff8a91507f77f867"
    instance_type="t2.micro"
    tags = {
      name="demo"
      environment="dev"
    }
}

locals {
  instance=aws_instance.demo-instance[*].id
}

output "instance_id" {
    value = local.instance
  
}