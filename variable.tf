variable "region" {
  description = "webapp application region"
  type        = string
  default     = "us-east-1"
}

variable "cidr_block" {
  description = "CIDR for webapp VPC"
  type        = string
  default     = "10.10.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
  default     = "10.10.1.0/24"
}

variable "public_subnet_2_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
  default     = "10.10.2.0/24"
}


variable "private_subnet_cidr" {
  description = "CIDR block for the private subnet"
  type        = string
  default     = "10.10.3.0/24"
}

variable "private_subnet_2_cidr" {
  description   = "CIDR block for the public subnet2"
  type          = string
  default       = "10.10.4.0/24"
}


variable "instance_type" {
    description = "EC2 instance type"
    type        =  string
    default     = "t2.micro"
}