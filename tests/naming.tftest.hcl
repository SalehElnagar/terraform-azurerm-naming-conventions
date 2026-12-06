variables {
  naming = {
    prefix      = "VN"
    location    = "canadacentral"
    namespace   = "Platform"
    purpose     = "Hub"
    environment = "Production"
  }
}

run "normalizes_names_and_tags" {
  command = plan

  assert {
    condition     = output.name == "vn-cac-platform-hub-prod"
    error_message = "The name must contain the normalized region and environment codes."
  }

  assert {
    condition     = output.tags["ManagedBy"] == "Terraform"
    error_message = "The generated tags must include the baseline ownership tag."
  }
}

run "allows_explicit_reserved_name" {
  command = plan

  variables {
    options = { name_override = "AzureFirewallSubnet" }
  }

  assert {
    condition     = output.name == "AzureFirewallSubnet"
    error_message = "The explicit name must retain its original case."
  }
}

run "rejects_unmapped_region" {
  command = plan

  variables {
    naming = {
      prefix      = "VN"
      location    = "not-an-azure-region"
      namespace   = "platform"
      purpose     = "hub"
      environment = "production"
    }
  }

  expect_failures = [output.location]
}

run "creates_resource_group_names" {
  command = plan
  module { source = "./modules/resource_group" }

  assert {
    condition     = output.name == "VN-CAC-PLATFORM-HUB-PROD" && output.location == "CAC"
    error_message = "The resource-group module must normalize the caller's prefix and region."
  }
}
