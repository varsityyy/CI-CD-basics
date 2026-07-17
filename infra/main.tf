terraform {
  required_version = ">= 1.5"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

provider     "local"      {}

resource "local_file" "website_file" {
  filename = "../site/index.html"

  content = <<EOT
<!DOCTYPE html>
<html>
  <head>
    <title>Jamal AWS DevOps Demo</title>
  </head>
  <body>
    <h1>Hello from Terraform - changed</h1>
    <p>This file was created using Terraform.</p>
  </body>
</html>
EOT
}