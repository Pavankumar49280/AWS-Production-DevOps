
resource "aws_iam_role" "jenkins_controller_role" {
  name = "jenkins-controller-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }

    ]

  })
}

resource "aws_iam_instance_profile" "jenkins_controller_profile" {
  name = "jenkins-controller-profile"
  role = aws_iam_role.jenkins_controller_role.name
}

resource "aws_iam_role_policy_attachment" "ssm_managed_instance" {
  role       = aws_iam_role.jenkins_controller_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}