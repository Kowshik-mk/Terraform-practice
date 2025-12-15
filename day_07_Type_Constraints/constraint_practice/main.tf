/*resource "aws_instance" "ec2" {
    ami= var.ami_id
    instance_type = var.instance_type
    count = var.count_ec2
     key_name = var.key_pair
    tags = {
      name= "demo-instance"
      environment= var.environment
    }
  
}
*/

#creating a securitygroup:

resource "aws_security_group" "sg" {
  
  name = var.securitygroup_name
  description = "this is basic security-group"
}

# Ingress rules (Inbound)

resource "aws_security_group_rule" "ssh" {
  type = "ingress"
  from_port = 22
  to_port = 22
  protocol = "tcp"
  cidr_blocks = [var.cidr_block_sg]
  security_group_id = aws_security_group.sg.id
  description = "allow ssh for this port"
}

# Ingress rules allow http

resource "aws_security_group_rule" "http" {
  type = "ingress"
  from_port = 80
  to_port = 80
  protocol = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
  security_group_id = aws_security_group.sg.id
  description = "allow http for this port"
}
# Ingress rules https

resource "aws_security_group_rule" "https" {
  type = "ingress"
  from_port = 443
  to_port = 443
  protocol = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
  security_group_id = aws_security_group.sg.id
  description = "allow https for this port"
}
