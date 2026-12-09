terraform {
  backend "s3" {
    bucket       = "pavan-devops-2027"
    key          = "production/jenkins-agent/terraform.tfstate"
    region       = "us-east-2"
    use_lockfile = true
  }
}