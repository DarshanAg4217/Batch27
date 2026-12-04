provider "aws" {
  region = "us-east-2a"
}

resource "aws_instance" "ec2-practice" {
  ami = "ami-00c110ece1fb90c0f"
  instance_type = "t3.micro"
  key_name = "terraform-key"
  vpc_security_group_ids = ["sg-05907cdbf587990a2"]

}
