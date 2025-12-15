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

variable "instance_types" {
  type = list(string)
  default = [ "t2.micro","t3.micro","t4g.micro" ]
}
 #prevent_destroy 
resource "aws_instance" "demo-instance" {
  ami = "ami-0fa3fe0fa7920f68e"
  instance_type = var.instance_types[0]
  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_s3_bucket" "critical-bucket" {
    bucket = "dev-unique-bucket-0001"

    lifecycle {
      prevent_destroy = true
    }
}

#ignore_changes
/*resource "aws_launch_template" "demo_lt" {
  name_prefix   = "demo-lt"
  image_id      = "ami-0abc123"   # valid AMI
  instance_type = "t3.micro"
}
resource "aws_autoscaling_group" "demo-auto-scale" {
    name = "demo-auto-scaling"
    max_size=5
    min_size=0
    desired_capacity=2

     launch_template {
    id      = aws_launch_template.demo_lt.id
    version = "$Latest"
  } 

lifecycle{
    ignore_changes = [ desired_capacity,min_size ]
}  
}

#replace_triggered_by

#launch template

resource "aws_launch_template" "web_app" {
 name = "template_webapp"
 image_id = "ami-123"
 instance_type = "t3.micro"
}

resource "aws_autoscaling_group" "web_app_asg" {
  desired_capacity = 3
  min_size = 1
  max_size = 5
  vpc_zone_identifier = [
    "subnet-0abc123",
    "subnet-0def456"
  ]


  launch_template {
    id = aws_launch_template.web_app.id
    version = "$Latest"
  }

  lifecycle {
    replace_triggered_by = [ aws_launch_template.web_app ]
  }
  
}

*/