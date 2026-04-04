
# Full Terraform Infra Project

Includes:
- Single-file Terraform root project
- GitHub Actions CI for PR validation

## Branch strategy

- `main` and `develop` should stay aligned.
- Create a feature branch from `develop` for any change (for example `feature/add-security-group`).
- Push the feature branch and open a PR targeting `develop`.
- The workflow runs on PRs to `develop` and on pushes to `develop`.
- After review and merge, keep `main` synced from `develop` as needed.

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

## Run locally
terraform init
terraform validate
terraform plan
