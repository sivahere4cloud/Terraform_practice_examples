variable "region" {
  description = "The AWS region to deploy resources"
  type        = string
}
variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string  
  
}
variable "vpc_name" {
  description = "The name of the VPC"
  type        = string  
}       
variable "bucket_name" {
  description = "The name of the S3 bucket"
  type        = string  
}
variable "instance_type" {
  description = "The type of EC2 instance"
  type        = string  
}
variable "ami_id" {
  description = "The AMI ID for the EC2 instance"
  type        = string  
}
variable "instance_name" {
  description = "The name of the EC2 instance"
  type        = string  
}