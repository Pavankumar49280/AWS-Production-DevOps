resource "aws_security_group" "jenkins_agents_sg" {
  description = "Security group for agent"
  vpc_id      = data.terraform_remote_state.my_vpc.outputs.vpc_id
  tags = {
    Name = "Jenkins-agent-sg"
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_vpc_security_group_ingress_rule" "jenkins_agent_ssh" {
  security_group_id            = aws_security_group.jenkins_agents_sg.id
  referenced_security_group_id = data.terraform_remote_state.jenkins_controller.outputs.jenkins_controller_security_group_id
  from_port                    = 22
  to_port                      = 22
  ip_protocol                  = "tcp"
}