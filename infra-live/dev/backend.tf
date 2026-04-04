
terraform {
  backend "s3" {
    bucket = "terraformmm"
    key    = "dev/terraform.tfstate"
    region = "ap-south-1"
    dynamodb_table = "terraform-lock"
  }
}
