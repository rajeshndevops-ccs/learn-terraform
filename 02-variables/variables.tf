variable "ami_id" {
  type        = string
  default     = "ami-0055977a6e828a4f4"
  description = "ami id for the instance"
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "instance type for the instance"
}

variable "ec2_tags" {
  type = map(string)
  default = {
    Name        = "roboshop-mongodb"
    Environment = "dev"
    Terraform   = "true"
    Project     = "roboshop"
    Component   = "MongoDB"
  }
}
 variable "cidr_block" {
  type        = list
  default     = ["0.0.0.0/0"]
 }

variable "from_port" {
  type        = number
  default     = 0
}




  