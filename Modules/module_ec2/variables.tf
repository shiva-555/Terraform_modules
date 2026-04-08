variable "region" {
  type        = string
  description = "region is N.verginia"
  default     = "us-east-1"
}


variable "ami" {
  type        = string
  description = "This is ubuntu machine"
  default     = "ami-01b14b7ad41e17ba4"
}


variable "instance_type" {
  type        = string
  description = "Type of the instance is t2.micro"
  default     = "t2.micro"
}

variable "key-name-dev" {
  type        = string
  description = "key pair for the dev instance"
  default     = "dev-key"
}
variable "public_key_path" {
  description = "Path to public key"
  type        = string
  default     = "id_rsa.pub"
}
