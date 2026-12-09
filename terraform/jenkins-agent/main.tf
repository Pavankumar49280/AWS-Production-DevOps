module "jenkins_agent_iam" {
  source = "../modules/iam/jenkins-agent"
}

resource "aws_instance" "jenkins_agent" {
  tags = {
    Name = "jenkins-agent-instance"
  }
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = "t3.micro"
  user_data              = file("${path.module}/user_data.sh")
  vpc_security_group_ids = [aws_security_group.jenkins_agents_sg.id]
  subnet_id              = data.terraform_remote_state.my_vpc.outputs.private_subnet1_id
  iam_instance_profile   = module.jenkins_agent_iam.jenkins_agent_profile
  key_name               = "sateeshkey"
  root_block_device {
    volume_size = 20
    volume_type = "gp3"
    encrypted   = true
  }
}