output "jenkins_controller_instance_id" {
  description = "ID of the Jenkins Controller EC2 instance"
  value       = aws_instance.jenkins_controller.id
}

output "jenkins_controller_private_ip" {
  description = "Private IP address of the Jenkins Controller"
  value       = aws_instance.jenkins_controller.private_ip
}

output "jenkins_controller_security_group_id" {
  description = "Security Group ID of the Jenkins Controller"
  value       = aws_security_group.jenkins_controller_sg.id
}