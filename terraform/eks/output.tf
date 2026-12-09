output "eks_cluster_name" {
  value = aws_eks_cluster.my_eks_cluster.name
}

output "eks_cluster_arn" {
  value = aws_eks_cluster.my_eks_cluster.arn
}

output "eks_node_group_name" {
  value = aws_eks_node_group.my_node_group.node_group_name
}

output "eks_node_group_arn" {
  value = aws_eks_node_group.my_node_group.arn
}

output "eks_cluster_endpoint" {
  value = aws_eks_cluster.my_eks_cluster.endpoint
}

output "eks_certificate_authority" {
  value = aws_eks_cluster.my_eks_cluster.certificate_authority[0].data
}