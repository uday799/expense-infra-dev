terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.30.0"
  }
  }

backend "s3" {
    bucket = "82-state-file-dev"
    key    = "expense-dev-app-alb"
    region = "us-east-1"
    dynamodb_table = "82-state-lock-dev"
	
	}


}

provider "aws" {
  # Configuration options
  region = "us-east-1"
}