terraform {
  required_providers {
    genesyscloud = {
      source  = "MyPureCloud/genesyscloud"
      version = "~> 1.0"
    }
  }
}

provider "genesyscloud" {
  oauthclient_id     = "c8d7703d-905a-4f21-9a33-ea81fa47572b"
  oauthclient_secret = "bY3zDV1ENoH5ztmny8jFy0XjLee96sFFPqZdnpF52JM"
  aws_region         = "us-east-1"
}

# 🔹 Lookup the existing Prod division
data "genesyscloud_auth_division" "prod" {
  name = "Prod"
}

# 🔹 Manage the existing Paris queue and move it into Prod
resource "genesyscloud_routing_queue" "paris" {
  name        = "Paris"
  description = "Paris queue moved into Prod division"
  division_id = data.genesyscloud_auth_division.prod.id
}

