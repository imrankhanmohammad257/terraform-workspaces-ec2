variable "env" {
  type        = string
  description = "Environment name (dev, staging, prod)"
}

variable "ami" {
  type        = string
  description = "AMI ID for EC2 instance"
}

variable "instance_type" {
  type        = string
  default     = "t2.micro"
}

variable "key_name" {
  type        = string
  description = "Name of AWS key pair for SSH"
}
