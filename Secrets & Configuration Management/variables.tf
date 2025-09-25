variable "environment" {
  description = "Environment (dev, qa, prod)"
  type        = string
  default     = "dev"
}

variable "secret_name" {
  description = "Name of the secret"
  type        = string
  default     = "app-credentials"
}

variable "secret_value" {
  description = "Initial secret value"
  type        = string
  default     = "{\"username\":\"admin\",\"password\":\"MySecurePass123!\"}"
}

variable "rotation_lambda_arn" {
  description = "Optional Lambda ARN for secret rotation"
  type        = string
  default     = ""
}
