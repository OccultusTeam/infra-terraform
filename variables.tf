variable "region" {
  description = "AWS region"
  default     = "ap-northeast-1"
  type        = string
}

variable "project_name" {
  description = "Project name used for tagging"
  type        = string
  default     = "k3s-chaos-lab"
}
