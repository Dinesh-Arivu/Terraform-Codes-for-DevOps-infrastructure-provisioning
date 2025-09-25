# -------------------------
# CloudWatch Log Group
# -------------------------
resource "aws_cloudwatch_log_group" "app_log_group" {
  name              = "/app/${var.environment}/logs"
  retention_in_days = 30

  tags = {
    Environment = var.environment
    Name        = "AppLogs-${var.environment}"
  }
}

# -------------------------
# CloudWatch Metric Filter
# -------------------------
resource "aws_cloudwatch_log_metric_filter" "error_count" {
  name           = "ErrorCount-${var.environment}"
  log_group_name = aws_cloudwatch_log_group.app_log_group.name
  pattern        = "ERROR"

  metric_transformation {
    name      = "ErrorCount"
    namespace = "App/${var.environment}"
    value     = "1"
  }
}

# -------------------------
# SNS Topic for Alarms
# -------------------------
resource "aws_sns_topic" "alarm_topic" {
  name = "cloudwatch-alarms-${var.environment}"
}

resource "aws_sns_topic_subscription" "alarm_email_sub" {
  topic_arn = aws_sns_topic.alarm_topic.arn
  protocol  = "email"
  endpoint  = var.alarm_email
}

# -------------------------
# CloudWatch Alarm
# -------------------------
resource "aws_cloudwatch_metric_alarm" "error_alarm" {
  alarm_name          = "HighErrorRate-${var.environment}"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  evaluation_periods  = 1
  metric_name         = aws_cloudwatch_log_metric_filter.error_count.metric_transformation[0].name
  namespace           = "App/${var.environment}"
  period              = 60
  statistic           = "Sum"
  threshold           = 5

  alarm_description   = "Alarm if ERROR logs exceed 5 per minute"
  alarm_actions       = [aws_sns_topic.alarm_topic.arn]

  tags = {
    Environment = var.environment
  }
}

# -------------------------
# CloudWatch Dashboard
# -------------------------
resource "aws_cloudwatch_dashboard" "app_dashboard" {
  dashboard_name = "App-Dashboard-${var.environment}"

  dashboard_body = jsonencode({
    widgets = [
      {
        type = "metric",
        x    = 0,
        y    = 0,
        width  = 12,
        height = 6,
        properties = {
          metrics = [
            [ "App/${var.environment}", "ErrorCount" ]
          ]
          title = "Error Count"
        }
      },
      {
        type = "metric",
        x    = 12,
        y    = 0,
        width  = 12,
        height = 6,
        properties = {
          metrics = [
            [ "AWS/EC2", "CPUUtilization", "InstanceId", "i-1234567890abcdef0" ]
          ]
          title = "EC2 CPU Utilization"
          period = 300
          stat   = "Average"
        }
      }
    ]
  })
}
