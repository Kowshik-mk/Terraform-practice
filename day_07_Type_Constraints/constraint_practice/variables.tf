variable "ami_id" {
    description = "this is the ami id"
    type = string
}

variable "instance_type" {
  description = "this is the instance type"
  type = string
}

variable "count_ec2" {
  description= "give the count of instance"
  type= number  
}

variable "environment" {
    description = "env of the instance"
    type = string   
}

variable "key_pair" {
    description = "enter the key"
    type = string
}

variable "securitygroup_name" {
  description = "name_of_the_sg"
  type = string
}

variable "cidr_block_sg" {
  description = "enter the ip address"
  type = string
}