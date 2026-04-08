variable "vpc_cidr" {
  description = "CIDR block for Dev-VPC"
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR for public subnet"
  default     = "10.0.1.0/24"
}

variable "public_subnet_cidr_2" {
  description = "CIDR for public subnet_2"
  default     = "10.0.2.0/24"
}

variable "az" {
  description = "Availability Zone"
  default     = "us-east-1a"
}

variable "az2" {
  description = "Availability Zone_2"
  default     = "us-east-1b"
}
