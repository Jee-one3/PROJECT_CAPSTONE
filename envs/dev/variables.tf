variable "region" {
  description = "AWS region"
  default     = "us-east-1"
}

variable "ami_id" {
  type = string
  
}
variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  default = "10.0.1.0/24"
}

variable "my_ip" {
  description = "Your public IP in CIDR format"
  type        = string
}

variable "env" {
  default = "dev"
}