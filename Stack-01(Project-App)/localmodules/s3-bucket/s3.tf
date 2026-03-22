resource "aws_s3_bucket" "back_app_bucket" {
    bucket = "project-${var.env_name}-back-app-bucket"
}

resource "aws_s3_bucket" "front_app_bucket" {
    bucket = "project-${var.env_name}-front-app-bucket"
  
}