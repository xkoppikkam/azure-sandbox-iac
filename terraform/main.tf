locals {
  config = jsondecode(file("${path.module}/../config/request.json"))
}

resource "azurerm_resource_group" "sandbox" {
  name     = local.config.resource_group_name
  location = local.config.location
}
