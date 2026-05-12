terraform {
  backend "s3" {

    bucket         = "767398018330-terraform-tfstate" 
    key            = "pharmacy/terraform.tfstate"
    region         = "eu-central-1"
    dynamodb_table = "terraform-lock"
    encrypt        = true
  }
}
