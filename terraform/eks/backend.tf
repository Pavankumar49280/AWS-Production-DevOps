terraform {
  backend "s3" {
    bucket       = "pavan-devops-2027"
    region       = "us-east-2"
    key          = "production/eks/terraform.tfstate"
    use_lockfile = true
  }
}