terraform {
  required_version = ">= 1.0"
}

resource "null_resource" "example" {
  triggers = {
    message = "simple terraform project"
  }
}

resource "null_resource" "feature_change" {
  triggers = {
    branch = "feat/1234"
    action = "add-basic-resource"
  }
}
