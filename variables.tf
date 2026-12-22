variable "content" {
    description = "The content of the file "
    type = string
    default = "Hello World!"
  
}


variable "region" {
  description = "aws region"
  type = string
}
variable "ami_id" {
    description = "The if of the ami id"
    type = string
  
}
variable "instance_type" {
    description = "Info for creating the instance "
    type = string
  
}

variable "key_name" {
    description = "Existing key"
    type = string
  
}
variable "instance_name" {
    description = "name of the EC2"
    type = string
  
}