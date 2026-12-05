
resource "aws_s3_bucket" "mybucket" {
  bucket = "terraform-practice-bucket18"

  tags = {
    Name = "My terraform bucket"
    Enviroment = "dev"
  }
}