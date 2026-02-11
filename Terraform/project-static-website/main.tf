terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.30.0"
    }
  }
}
provider "aws" {
    region = "us-east-1"
  
}

resource "aws_s3_bucket" "mywebsite-bucket" {
  bucket = "mywebsite-bucket-223324543"
}

resource "aws_s3_bucket_public_access_block" "public_access" {
  bucket = aws_s3_bucket.mywebsite-bucket.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_policy" "mywebsite" {
    bucket = aws_s3_bucket.mywebsite-bucket.id
    policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid = "PublicRead"

        Effect = "Allow"

        Principal = "*"

        Action = "s3:GetObject"

        Resource = "${aws_s3_bucket.mywebsite-bucket.arn}/*"
      }
    ]
  })
}

resource "aws_s3_bucket_website_configuration" "website" {
  bucket = aws_s3_bucket.mywebsite-bucket.id

  index_document {
    suffix = "index.html"
  }

 
}


resource "aws_s3_object" "index_html" {
  bucket = aws_s3_bucket.mywebsite-bucket.id
  source = "./index.html"
  key = "index.html"
  content_type = "text/html"
  etag = filemd5("./index.html")
}

resource "aws_s3_object" "style_css" {
  bucket = aws_s3_bucket.mywebsite-bucket.id
  source = "./style.css"
  key = "style.css"
  content_type = "text/css"
  etag = filemd5("./style.css")
}

output "name" {
  value = aws_s3_bucket_website_configuration.website.website_endpoint
}