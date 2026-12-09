module "eks_cluster" {
  source = "../modules/iam/eks-cluster"
}

module "eks_node" {
  source = "../modules/iam/eks-Node"
}

module "vpc_cni" {
  source = "../modules/iam/vpc-cni"
}

resource "aws_eks_cluster" "my_eks_cluster" {
  name     = "production-cluster"
  role_arn = module.eks_cluster.eks_cluster_arn
  version  = "1.36"
  vpc_config {
    subnet_ids              = [data.terraform_remote_state.vpc.outputs.private_subnet1_id, data.terraform_remote_state.vpc.outputs.private_subnet2_id, data.terraform_remote_state.vpc.outputs.private_subnet3_id]
    endpoint_private_access = true
    endpoint_public_access  = false
  }
  tags = {
    Name = "production-cluster"
  }

}

resource "aws_eks_node_group" "my_node_group" {
  node_group_name = "production-eks-node-group"
  cluster_name    = aws_eks_cluster.my_eks_cluster.name
  node_role_arn   = module.eks_node.eks_node_arn
  subnet_ids      = [data.terraform_remote_state.vpc.outputs.private_subnet1_id, data.terraform_remote_state.vpc.outputs.private_subnet2_id, data.terraform_remote_state.vpc.outputs.private_subnet3_id]
  instance_types  = ["c7i-flex.large"]
  update_config {
    max_unavailable = 1
  }
  scaling_config {
    desired_size = 3
    min_size     = 2
    max_size     = 3
  }
}

resource "aws_eks_addon" "pod_identity_agent" {
  cluster_name = aws_eks_cluster.my_eks_cluster.name
  addon_name   = "eks-pod-identity-agent"
  depends_on   = [aws_eks_cluster.my_eks_cluster]
}

resource "aws_eks_pod_identity_association" "my_pod_association" {
  cluster_name    = aws_eks_cluster.my_eks_cluster.name
  namespace       = "kube-system"
  service_account = "aws-node"
  role_arn        = module.vpc_cni.vpc_cni_role_arn
  depends_on      = [aws_eks_addon.pod_identity_agent]
}