terraform {
  required_version = "~> 1.8.0" # 테라폼 버전

  required_providers {  # 프로바이터 버전을 나열
    random = {
      version = ">= 3.0.0, < 3.6.0"
    }
    aws = {
      version = "~> 5.0"
    }
  }

  cloud {
    organization = "<My_ORG_NAME>"

    workspaces {
      name = "my-first-workspace"
    }
  }

  backend "local" {
    path = "relative/path/to/terraform.tfstate"
  }
}