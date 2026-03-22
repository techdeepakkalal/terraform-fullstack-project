module "s3" {
    source = "./localmodules/s3-bucket"
    env_name = var.env_name
}