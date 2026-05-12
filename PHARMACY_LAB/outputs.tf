output "api_invoke_url" {
  description = "Base URL for the API Gateway"
  value       = aws_api_gateway_stage.pharmacy_api.invoke_url
}

output "medicines_endpoint" {
  description = "Endpoint for all medicines"
  value       = "${aws_api_gateway_stage.pharmacy_api.invoke_url}/medicines"
}

output "pharmacists_endpoint" {
  description = "Endpoint for all pharmacists"
  value       = "${aws_api_gateway_stage.pharmacy_api.invoke_url}/pharmacists"
}

output "cloudfront_frontend_url" {
  description = "URL of the CloudFront distribution hosting the Frontend SPA"
  value       = "https://${aws_cloudfront_distribution.frontend_distribution.domain_name}"
}

output "frontend_bucket_name" {
  description = "Name of the S3 bucket hosting the frontend"
  value       = aws_s3_bucket.frontend_bucket.id
}
