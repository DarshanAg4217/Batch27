# EC2 related variables
variable "aws_region"{
    default = "us-east-2"
    description = "AWS region to deploy resources"
}

variable "ami_id" {
    default = "ami-00c110ece1fb90c0f"
    description = "AMI ID for the EC2 instance"
}

variable "instance_type" {
    default = "t3.micro"
    description = "Instance type for the EC2 instance"
}

variable "key_name" {
    default = "terraform-key"
    description = "Key pair name for the EC2 instance"
}

variable "security_group_id" {
    default = ["sg-05907cdbf587990a2"]
    description = "Security group ID for the EC2 instance"
}

variable "security_group_id_myvpc" {
    default = [aws_security_group.allow_ssh.id]
    description = "Security group ID for the EC2 instance in my VPC"

}

# Bucket related variables

variable "bucket_name" {
    default = "terraform-practice-bucket18"
    description = "S3 bucket name for Terraform state"
}

variable "bucket_key" {
    default = "terraform.tfstate"
    description = "Key for the Terraform state file in S3 bucket"
}

variable "bucket_region" {
    default = "us-east-2"
    description = "Region for the S3 bucket"
}


variable "project_name" {
    default = "myproject"
    description = "Project name for tagging resources"
}