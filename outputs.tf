output "request_bucket_arn" {
  description = "The ARN of the request S3 bucket"
  value       = aws_s3_bucket.request_bucket.arn
}

output "response_bucket_arn" {
  description = "The ARN of the response S3 bucket"
  value       = aws_s3_bucket.response_bucket.arn
}

output "lambda_function_arn" {
  description = "The ARN of the Lambda function"
  value       = aws_lambda_function.translate_lambda.arn
}