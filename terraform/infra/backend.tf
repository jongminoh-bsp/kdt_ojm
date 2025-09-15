terraform {
  backend "s3" {
    bucket         = "tfstate-skyline-ojm-apne2"
    key            = "infra/terraform.tfstate"
    region         = "ap-northeast-2"
    dynamodb_table = "tfstate-lock-skyline-ojm"
    encrypt        = true
  }
}

