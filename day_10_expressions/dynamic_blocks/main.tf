variable "demo"{
type = list(object({
   port= number
   protocol= string
   cidr_blocks=list(string)
   description=string
}))
}

resource "aws_security_group" "demo" {
name = "demo-sg-group"  

dynamic "ingress" {
  for_each =   var.demo
  content {
    from_port = ingress.value.port
    to_port = ingress.value.port
    protocol = ingress.value.protocol
    cidr_blocks = ingress.value.cidr_blocks
    description = ingress.value.description
  }
}
}