resource "aws_security_group" "jenkins_controller_sg" {
  description = "Security group for jenkins controller"
  vpc_id      = data.terraform_remote_state.my_vpc.outputs.vpc_id
  tags = {
    Name = "jenkins-controller-sg"
  }

  egress {
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
    protocol    = "-1"
  }
}