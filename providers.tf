terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.32.1"
    }
  }
  backend "s3" {
    bucket = "aws-s3-1234322312"
    key = "terraform.tfstate"
    region = "us-east-1"
  }
}