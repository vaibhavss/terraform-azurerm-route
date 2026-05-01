module "route" {
  source = "../.."

  name                   = "default-egress"
  resource_group_name    = "rg-connectivity-dev-we-001"
  route_table_name       = "rt-hub-egress"
  address_prefix         = "0.0.0.0/0"
  next_hop_type          = "VirtualAppliance"
  next_hop_in_ip_address = "10.0.0.4"
}
