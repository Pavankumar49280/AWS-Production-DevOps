output "jenkins_controller_instance_profile" {
  value = aws_iam_instance_profile.jenkins_controller_profile.name
}