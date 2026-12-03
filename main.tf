terraform {
  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 5"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3"
    }
  }
}

resource "random_id" "suffix" {
  byte_length = 3

  keepers = {
    worker_name = var.worker_name
  }
}

locals {
  script_name = "${var.worker_name}-${random_id.suffix.hex}"
}

resource "cloudflare_workers_script" "this" {
  account_id         = var.account_id
  script_name        = local.script_name
  content            = file("${path.module}/worker.js")
  main_module        = "worker.js"
  compatibility_date = "2026-11-01"

  bindings = [
    {
      name = "MESSAGE"
      type = "plain_text"
      text = var.message
    }
  ]
}

resource "cloudflare_workers_script_subdomain" "this" {
  account_id       = var.account_id
  script_name      = cloudflare_workers_script.this.script_name
  enabled          = true
  previews_enabled = false
}
