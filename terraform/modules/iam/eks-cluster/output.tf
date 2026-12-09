output "eks_cluster_arn" {
  value = aws_iam_role.cluster_role.arn
}