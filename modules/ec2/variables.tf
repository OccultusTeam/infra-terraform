variable "instance_type_control_plane" {
  description = "Instance type for the control plane"
  default     = "t3.micro"
  type        = string
}

variable "instance_type_worker" {
  description = "Instance type for the worker nodes"
  default     = "t3.micro"
  type        = string
}

variable "instance_type_observability" {
  description = "Instance type for the observability nodes"
  default     = "t3.Large"
  type        = string

}

variable "vpc_id" {
  type = string
}

variable "vpc_cidr" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "project_name" {
  description = "Project name used for tagging"
  type        = string
}

variable "region" {
  description = "AWS region"
  type        = string
}
