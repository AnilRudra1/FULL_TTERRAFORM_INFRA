terraform {
  backend "s3" {
    key            = "terraform.tfstate"
    # Remaining values are provided at init time via CLI or CI.
    # Example local command after running bootstrap:
    # terraform init -backend-config="bucket=<from-bootstrap-output>" \
    #   -backend-config="region=us-east-1" \
    #   -backend-config="dynamodb_table=<from-bootstrap-output>"
  }
}
