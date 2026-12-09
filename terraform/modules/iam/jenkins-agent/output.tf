output "jenkins_agent_profile" {
  description = "IAM instance profile name for Jenkins Agent"
  value       = aws_iam_instance_profile.jenkins_agent_profile.name
}