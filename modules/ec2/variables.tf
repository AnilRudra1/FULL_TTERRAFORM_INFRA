variable "public_subnet_ids" {
  description = "Subnet IDs where public EC2 instances will be created"
  type        = list(string)
}

variable "private_subnet_ids" {
  description = "Subnet IDs where private EC2 instances will be created"
  type        = list(string)
}

variable "public_sg_id" {
  description = "Security group ID for public EC2 instances"
  type        = string
}

variable "private_sg_id" {
  description = "Security group ID for private EC2 instances"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for all instances"
  type        = string
  default     = "t3.micro"
}

variable "ami_name_filter" {
  description = "AMI name filter for the Amazon Linux image"
  type        = string
  default     = "amzn2-ami-hvm-*-x86_64-gp2"
}
