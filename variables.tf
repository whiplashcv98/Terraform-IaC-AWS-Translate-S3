variable "request_bucket_name" {
  description = "Name for the S3 bucket to store translation requests"
  type        = string
  default     = "clements-translate-requests"
}

variable "response_bucket_name" {
  description = "Name for the S3 bucket to store translated responses"
  type        = string
  default     = "clements-translate-responses"
}