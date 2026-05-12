resource "aws_sns_topic" "alarms" {
  name = "${module.glabel.id}-alarms-topic"
}

resource "aws_sns_topic_subscription" "alarms_email" {
  topic_arn = aws_sns_topic.alarms.arn
  protocol  = "email"
  endpoint  = var.alarm_email
}


resource "aws_sns_topic" "billing_alarms" {
  provider = aws.us-east-1
  name     = "${module.glabel.id}-billing-alarms-topic"
}

resource "aws_sns_topic_subscription" "billing_alarms_email" {
  provider  = aws.us-east-1
  topic_arn = aws_sns_topic.billing_alarms.arn
  protocol  = "email"
  endpoint  = var.alarm_email
}


resource "aws_cloudwatch_metric_alarm" "billing_alarm" {
  provider            = aws.us-east-1
  alarm_name          = "${module.glabel.id}-billing-alarm"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  evaluation_periods  = 1
  metric_name         = "EstimatedCharges"
  namespace           = "AWS/Billing"
  period              = 21600 
  statistic           = "Maximum"
  threshold           = var.billing_threshold
  alarm_description   = "Billing alarm when EstimatedCharges exceeds $${var.billing_threshold}"
  alarm_actions       = [aws_sns_topic.billing_alarms.arn]

  dimensions = {
    Currency = "USD"
  }
}


locals {
  lambda_functions = {
    get_all_medicines   = module.lambda_get_all_medicines.function_name
    get_medicine        = module.lambda_get_medicine.function_name
    get_all_pharmacists = module.lambda_get_all_pharmacists.function_name
    create_medicine     = module.lambda_create_medicine.function_name
    create_pharmacist   = module.lambda_create_pharmacist.function_name
    update_medicine     = module.lambda_update_medicine.function_name
    delete_medicine     = module.lambda_delete_medicine.function_name
    update_pharmacist   = module.lambda_update_pharmacist.function_name
    delete_pharmacist   = module.lambda_delete_pharmacist.function_name
  }
}

resource "aws_cloudwatch_log_metric_filter" "lambda_errors" {
  for_each       = local.lambda_functions
  name           = "${each.value}-error-filter"
  pattern        = "?ERROR ?Exception ?\"Task timed out\""
  log_group_name = "/aws/lambda/${each.value}"

  metric_transformation {
    name      = "${each.value}-ErrorCount"
    namespace = "PharmacyLabAlarms"
    value     = "1"
  }
}

resource "aws_cloudwatch_metric_alarm" "lambda_errors_alarm" {
  for_each            = local.lambda_functions
  alarm_name          = "${each.value}-errors-alarm"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  evaluation_periods  = 1
  metric_name         = aws_cloudwatch_log_metric_filter.lambda_errors[each.key].metric_transformation[0].name
  namespace           = aws_cloudwatch_log_metric_filter.lambda_errors[each.key].metric_transformation[0].namespace
  period              = 60
  statistic           = "Sum"
  threshold           = 1
  alarm_description   = "Alarm when ${each.value} has errors"
  alarm_actions       = [aws_sns_topic.alarms.arn]
  treat_missing_data  = "notBreaching"
}

locals {
  crud_lambda_functions = {
    create_medicine   = module.lambda_create_medicine.function_name
    create_pharmacist = module.lambda_create_pharmacist.function_name
    update_medicine   = module.lambda_update_medicine.function_name
    delete_medicine   = module.lambda_delete_medicine.function_name
    update_pharmacist = module.lambda_update_pharmacist.function_name
    delete_pharmacist = module.lambda_delete_pharmacist.function_name
  }
}

resource "aws_cloudwatch_metric_alarm" "crud_operations_alarm" {
  for_each            = local.crud_lambda_functions
  alarm_name          = "${each.value}-invocation-alarm"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  evaluation_periods  = 1
  metric_name         = "Invocations"
  namespace           = "AWS/Lambda"
  period              = 60
  statistic           = "Sum"
  threshold           = 1
  alarm_description   = "Alarm when ${each.value} is invoked (add/edit/delete operation)"
  alarm_actions       = [aws_sns_topic.alarms.arn]
  treat_missing_data  = "notBreaching"

  dimensions = {
    FunctionName = each.value
  }
}

resource "aws_cloudwatch_dashboard" "business_metrics" {
  dashboard_name = "${module.glabel.id}-BusinessMetrics"

  dashboard_body = jsonencode({
    widgets = [
      {
        type   = "metric"
        x      = 0
        y      = 0
        width  = 12
        height = 6
        properties = {
          metrics = [
            ["AWS/CloudFront", "Requests", "Region", "Global", "DistributionId", aws_cloudfront_distribution.frontend_distribution.id]
          ]
          view    = "timeSeries"
          stacked = false
          region  = "us-east-1"
          title   = "Page Views (CloudFront Requests)"
          period  = 300
        }
      },
      {
        type   = "metric"
        x      = 12
        y      = 0
        width  = 12
        height = 6
        properties = {
          metrics = [
            ["AWS/Lambda", "Invocations", "FunctionName", module.lambda_create_medicine.function_name],
            [".", ".", ".", module.lambda_create_pharmacist.function_name]
          ]
          view    = "bar"
          stacked = true
          region  = var.region
          title   = "New Entries (Lambda Invocations)"
          period  = 300
        }
      },
      {
        type   = "metric"
        x      = 0
        y      = 6
        width  = 12
        height = 6
        properties = {
          metrics = [
            for k, fn in local.lambda_functions :
            ["AWS/Lambda", "Errors", "FunctionName", fn]
          ]
          view    = "timeSeries"
          stacked = false
          region  = var.region
          title   = "Lambda Errors"
          period  = 300
        }
      },
      {
        type   = "metric"
        x      = 12
        y      = 6
        width  = 12
        height = 6
        properties = {
          metrics = [
            for k, fn in local.lambda_functions :
            ["AWS/Lambda", "Duration", "FunctionName", fn]
          ]
          view    = "timeSeries"
          stacked = false
          region  = var.region
          title   = "Lambda Latency"
          period  = 300
        }
      }
    ]
  })
}
