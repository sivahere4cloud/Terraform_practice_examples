terraform {
  backend "s3" {
    bucket         = "my-terraform-state-bucket-9133"
    key            = "dev/terraform.tfstate"
    region         = "eu-west-2"
    dynamodb_table = "terraform-lock"
    encrypt        = true
  }
}
provider "aws" {
  region =var.region
}
module "my_vpc" {
  source = "./modules/vpc"
  vpc_cidr = var.vpc_cidr
  vpc_name = var.vpc_name
  
}
module "my_s3" {
    source = "./modules/s3"
    bucket_name = var.bucket_name
  
}
module "my_ec2" {
    source = "./modules/ec2"
    instance_type = var.instance_type
    ami_id = var.ami_id
   instance_name= var.instance_name
}