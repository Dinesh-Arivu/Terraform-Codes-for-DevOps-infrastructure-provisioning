variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "alarm_email" {
  description = "Email address for CloudWatch alarms"
  type        = string
}
