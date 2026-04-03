terraform {
  backend "s3" {
    bucket       = "yamahas3-serverbucket"
    key          = "prod/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}