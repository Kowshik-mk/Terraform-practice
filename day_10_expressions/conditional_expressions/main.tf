#conditional expression

variable "tags" {
    description = "tag for instance"
    type = map(string)
    default = {
      "Name" = "demo-instance"
      "environment"="prod"
      "created_by"="tf"
    }
  
}
resource "aws_instance" "test" {
  ami="ami-0ff8a91507f77f867"
  instance_type= var.tags["environment"]=="dev"? "t2.micro":"t3.micro"
  tags=var.tags
  associate_public_ip_address = var.tags["environment"]=="dev"? true : false
}