terraform {
    backend "s3" {
        bucket = "terraform-practice-bucket18"
        key = "terraform.tfstate"
        region = "us-east-2"

         tags = {
            Enviroment = "dev"
        }
    }
}