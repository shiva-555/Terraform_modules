module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 20.0"

  cluster_name    = var.cluster_name
  cluster_version = var.cluster_version

  vpc_id     = var.vpc_id
  subnet_ids = var.subnet_ids

  cluster_endpoint_public_access  = true  # ✅ FIX
  cluster_endpoint_private_access = false # optional

  # for IAM user authenticaion in eks that is user map iam user into the cluster
  access_entries = {
    admin = {
      principal_arn = "arn:aws:iam::357980557262:user/shivam" # ⚠️ verify case

      policy_associations = {
        admin = {
          policy_arn = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"

          access_scope = {
            type = "cluster"
          }
        }
      }
    }
  }

  eks_managed_node_groups = {
    dev_nodes = {
      instance_types = ["t3.medium"]
      ami_type       = "AL2_x86_64"
      min_size       = 1
      max_size       = 2
      desired_size   = 1
    }
  }
}
