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


variable "private_subnet_cidr" {
  type = string
}

variable "availability_zone" {
  description = "Availability Zone for resources"
  type        = string
}

variable "env" {
  default = "prod"

}
