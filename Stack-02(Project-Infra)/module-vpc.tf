module "vpc" {
    source = "./localmodules/networking"
    
    vpc_cidr = var.vpc_cidr
    env_name = var.env_name
    public_subnet_count = var.public_subnet_count
    private_subnet_count = var.private_subnet_count
}