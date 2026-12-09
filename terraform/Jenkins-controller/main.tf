module "jenkins_controller_iam" {
  source = "../modules/iam/jenkins-controller"
}

resource "aws_instance" "jenkins_controller" {
  tags = {
    Name = "Jenkins-controller"
  }
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = "c7i-flex.large"
  vpc_security_group_ids = [aws_security_group.jenkins_controller_sg.id]
  subnet_id              = data.terraform_remote_state.my_vpc.outputs.private_subnet1_id
  iam_instance_profile   = module.jenkins_controller_iam.jenkins_controller_instance_profile
  root_block_device {
    volume_size = 25
    volume_type = "gp3"
    encrypted   = true
  }

  user_data = file("${path.module}/user_data.sh")
}