
# VPC Module
module "vpc" {
  source             = "./modules/vpc"
  vpc_cidr           = "10.0.0.0/16"
  availability_zones = ["us-east-2a", "us-east-2b"]
}

# EC2 Module
module "ec2" {
  source        = "./modules/ec2"
  subnet_id     = module.vpc.public_subnet_ids[0]
  instance_type = "t2.micro"
  key_name      = "my-existing-key"   
}

# S3 Module
module "s3" {
  source      = "./modules/s3"
  bucket_name = "shivam-terraform-demo-bucket"
}

# RDS Module
module "rds" {
  source     = "./modules/rds"
  subnet_ids = module.vpc.private_subnet_ids
  db_name    = "testdb"
  username   = "admin"
  password   = "Password123!"
}
