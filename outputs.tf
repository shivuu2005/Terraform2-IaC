output "vpc_id" {
  value = module.vpc.vpc_id
}

output "subnet_ids" {
  value = module.vpc.public_subnet_ids
}

output "ec2_id" {
  value = module.ec2.ec2_id
}

output "rds_endpoint" {
  value = module.rds.rds_endpoint
}

output "bucket_id" {
  value = module.s3.bucket_id
}
