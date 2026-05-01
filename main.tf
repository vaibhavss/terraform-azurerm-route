resource "azurerm_route" "this" {
  name                   = var.name
  resource_group_name    = var.resource_group_name
  route_table_name       = var.route_table_name
  address_prefix         = var.address_prefix
  next_hop_type          = var.next_hop_type
  next_hop_in_ip_address = var.next_hop_in_ip_address

  dynamic "timeouts" {
    for_each = var.timeouts == null ? [] : [var.timeouts]

    content {
      create = try(timeouts.value.create, null)
      read   = try(timeouts.value.read, null)
      update = try(timeouts.value.update, null)
      delete = try(timeouts.value.delete, null)
    }
  }

  lifecycle {
    precondition {
      condition     = var.next_hop_type == "VirtualAppliance" ? var.next_hop_in_ip_address != null : var.next_hop_in_ip_address == null
      error_message = "next_hop_in_ip_address must be set only when next_hop_type is VirtualAppliance."
    }
  }
}
