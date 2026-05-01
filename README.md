# terraform-azurerm-route

Reusable Terraform module for `azurerm_route`.

## Notes

- Use this module when route lifecycle should be managed independently from the route table resource.
- `next_hop_in_ip_address` is validated so it is only supplied with `VirtualAppliance`.

## Example

```hcl
module "route" {
  source = "../.."

  name                = "default-egress"
  resource_group_name = "rg-connectivity-dev-we-001"
  route_table_name    = "rt-hub-egress"
  address_prefix      = "0.0.0.0/0"
  next_hop_type       = "VirtualAppliance"
  next_hop_in_ip_address = "10.0.0.4"
}
```
