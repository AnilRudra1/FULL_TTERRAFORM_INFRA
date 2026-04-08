
# Full Terraform Infra Project

Includes:
- Single-file Terraform root project
- GitHub Actions CI for PR validation

## Branch strategy

- `develop` is the integration branch for feature work.
- Create a feature branch from `develop` for any change (for example `feature/add-security-group`).
- Push the feature branch and open a PR targeting `develop`.
- The workflow runs `terraform plan` on PRs into `develop`.
- After PR review and merge, pushing into `develop` triggers `terraform apply`.
- Use GitHub branch protection on `develop` to require PR review before merge.
- Keep `main` synced from `develop` as needed.

## Git flow example

```bash
git checkout develop
git pull origin develop
git checkout -b feature/add-security-group
# make changes
git add .
git commit -m "Add security group rule"
git push -u origin feature/add-security-group
```

Then open a PR into `develop`.

## Bootstrap (First Time Setup)

**Important:** You cannot create the S3 bucket and use it as backend in the same Terraform apply (chicken-and-egg problem). So you need to do this in two steps:

1. **First, use local backend to create the bucket:**
   ```bash
   # Edit variables.tf and change state_bucket_name to a unique name
   terraform init  # Uses local backend initially
   terraform apply  # Creates the S3 bucket with versioning
   ```

2. **Then, switch to S3 backend:**
   ```bash
   terraform init -backend-config="bucket=<your-bucket-name>" -backend-config="region=us-east-1"
   terraform apply  # Now state is stored in S3
   ```

The S3 bucket will have versioning enabled automatically.

## Run locally
terraform validate
terraform plan
terraform apply

## Backend and CI setup

- The Terraform backend is configured for S3 state storage with DynamoDB locking.
- In GitHub Actions, configure these repository secrets:
  - `AWS_ACCESS_KEY_ID`
  - `AWS_SECRET_ACCESS_KEY`
  - `AWS_REGION`
  - `TF_BACKEND_BUCKET`
  - `TF_BACKEND_KEY`
  - `TF_BACKEND_REGION`
  - `TF_BACKEND_DYNAMODB_TABLE`
- `terraform plan` runs on PRs targeting `develop`.
- `terraform apply` runs automatically on pushes to `develop` after merge.
- The apply job uses the GitHub environment `deploy`; protect that environment if you want manual gate checks.
