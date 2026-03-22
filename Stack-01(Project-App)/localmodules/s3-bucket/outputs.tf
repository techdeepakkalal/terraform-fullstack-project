output "be_app_bucket" {
  value = aws_s3_bucket.back_app_bucket.id
}

output "fe_app_bucket" {
  value = aws_s3_bucket.front_app_bucket.id
}