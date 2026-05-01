output "id" {
  description = "The route ID."
  value       = azurerm_route.this.id
}

output "name" {
  description = "The route name."
  value       = azurerm_route.this.name
}

output "address_prefix" {
  description = "The destination prefix for the route."
  value       = azurerm_route.this.address_prefix
}

output "next_hop_type" {
  description = "The route next hop type."
  value       = azurerm_route.this.next_hop_type
}
