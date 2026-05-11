# Variables
variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-west-2"
}

variable "project_name" {
  description = "Project name for tagging"
  type        = string
  default     = "terraform-query-demo"
}

variable "approved_ami_owner_account_id" {
  description = "AWS account ID that owns the approved Ubuntu 24.04 AMIs"
  type        = string
  default     = "888995627335"
}

variable "public_key" {
  description = "Optional SSH public key for EC2 instances"
  type        = string
  default     = ""
}
