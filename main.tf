module "cluster" {
  source = "./modules/cluster"
  providers = {
    random = random
  }
}

module "app" {
  source = "./modules/app"
  cluster_id = module.cluster.cluster_id
}
