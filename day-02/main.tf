terraform{
    required_providers{
        aws{
            source = "hasicorp/aws"
            version = "~>6.0"
        }
    }
}

providers "aws"{
    region = "us-east-01"
}

resource "aws_vpc" "demo"{
    cidr_block = "10.0.0.0/16"
}