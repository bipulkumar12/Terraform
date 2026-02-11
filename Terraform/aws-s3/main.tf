terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.30.0"
    }
  }
}

provider "aws" {
  # Configuration options
  region =  "us-east-1"
}

resource "aws_s3_bucket" "demo" {
  
  bucket = "bipul-tf-s3demo-887678768768"

  tags = {
    Name = "demo-tf"
    Enviroment = "dev"
  }
}
resource "aws_s3_bucket_versioning" "demo" {
    bucket = aws_s3_bucket.demo.id

    versioning_configuration {
      status = "Enabled"
    }
}

resource "aws_s3_object" "image_file" {
    bucket = aws_s3_bucket.demo.id
    key = "images/demo_fl"
    source = "C:/Users/TECHFIX2/Downloads/demo_fl.png"
    etag = filemd5("C:/Users/TECHFIX2/Downloads/demo_fl.png")
}

resource "aws_s3_object" "name" {
  bucket = aws_s3_bucket.demo.id
  key = "images/vm2"
  source = "C:/Users/TECHFIX2/Downloads/vm2.png"
  etag = filemd5("C:/Users/TECHFIX2/Downloads/vm2.png")
}