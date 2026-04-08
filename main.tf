module "ec2" {
  source = "./Modules/module_ec2"
}
module "vpc" {
  source = "./Modules/module_vpc"
}
module "eks" {
  source = "./modules/module_eks"

  cluster_name    = "dev-eks-cluster"
  cluster_version = "1.28"

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.public_subnet_ids
}
