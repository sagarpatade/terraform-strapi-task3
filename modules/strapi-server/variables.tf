variable "ami_id" {
  description = "AMI ID for Ubuntu 24.04"
  type        = string
}

variable "instance_type" {
  description = "EC2 Instance Type"
  type        = string
  default     = "t2.medium" 
}

variable "key_name" {
  description = "Name for the key pair"
  type        = string
  default     = "strapi-key"
}