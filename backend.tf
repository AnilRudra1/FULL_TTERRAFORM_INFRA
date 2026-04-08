terraform {
  backend "s3" {
    key    = "terraform.tfstate"
    # bucket and region will be provided at init time
    # Example: terraform init -backend-config="bucket=your-bucket" -backend-config="region=us-east-1"
  }
}
