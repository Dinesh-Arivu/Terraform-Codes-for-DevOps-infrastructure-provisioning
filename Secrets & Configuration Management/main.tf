# -------------------------
# Create Secrets Manager Secret
# -------------------------
resource "aws_secretsmanager_secret" "app_secret" {
  name                    = "${var.secret_name}-${var.environment}"
  description             = "Secret for ${var.environment} environment"
  recovery_window_in_days = 7

  tags = {
    Environment = var.environment
    Name        = "${var.secret_name}-${var.environment}"
  }

  rotation_lambda_arn = var.rotation_lambda_arn != "" ? var.rotation_lambda_arn : null
}

# -------------------------
# Store Secret Value
# -------------------------
resource "aws_secretsmanager_secret_version" "app_secret_version" {
  secret_id     = aws_secretsmanager_secret.app_secret.id
  secret_string = var.secret_value
}

# -------------------------
# IAM Policy for Secret Access
# -------------------------
resource "aws_iam_policy" "secret_access_policy" {
  name        = "${var.secret_name}-${var.environment}-policy"
  description = "Allow access to ${var.secret_name} secret"

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect = "Allow",
        Action = [
          "secretsmanager:GetSecretValue",
          "secretsmanager:DescribeSecret"
        ],
        Resource = aws_secretsmanager_secret.app_secret.arn
      }
    ]
  })
}

# -------------------------
# Example IAM Role and Attach Policy
# -------------------------
resource "aws_iam_role" "app_role" {
  name               = "${var.secret_name}-${var.environment}-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect = "Allow",
        Principal = {
          Service = "ec2.amazonaws.com"
        },
        Action = "sts:AssumeRole"
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "attach_secret_policy" {
  role       = aws_iam_role.app_role.name
  policy_arn = aws_iam_policy.secret_access_policy.arn
}
