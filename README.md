# Azure naming conventions

Generate deterministic Azure resource names and tags from region, environment,
namespace, and purpose. This module creates no cloud resources and requires no
Azure credentials. It does not validate each Azure resource type's length or
global uniqueness requirements. Check those separately before adopting the
names in an existing stack: changing a resource name can force replacement.

Derived from [the original naming conventions library](https://github.com/SalehElnagar/terraform-conventions/tree/v0.2.0).
The root module generates general resource names. The included
`modules/resource_group` and `modules/tags` support resource-group and tag-only
use cases. `modules/common` holds the shared region and environment maps.

## Example

```hcl
module "resource_name" {
  source = "salehelnagar/naming-conventions/azurerm"
  version = "0.1.0"

  naming = {
    prefix      = "VN"
    location    = "canadacentral"
    namespace   = "platform"
    purpose     = "hub"
    environment = "production"
  }
}

output "vnet_name" {
  value = module.resource_name.name
}
```

The example produces `vn-cac-platform-hub-prod`. Azure region and environment
codes, the label order, and supplemental tags can all be customized.

## Local checks

Run `terraform init -backend=false`, `terraform validate`, and `terraform test`.

## Source history

The three original changes to the naming and tag modules are retained in this
repository's ancestry with their original Git authors and timestamps. Their
commit IDs differ because the history includes only the four relevant module
directories. Each imported commit records its original upstream commit ID.
Registry packaging is recorded separately at its actual date.
