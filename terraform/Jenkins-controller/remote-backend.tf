data "terraform_remote_state" "my_vpc" {
  backend = "s3"
  config = {
    bucket = "pavan-devops-2027"
    key    = "production/vpc/terraform.tfstate"
    region = "us-east-2"
  }
}