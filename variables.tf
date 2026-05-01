variable "name" {
  description = "The route name."
  type        = string
}

variable "resource_group_name" {
  description = "The resource group that contains the route table."
  type        = string
}

variable "route_table_name" {
  description = "The route table that will contain the route."
  type        = string
}

variable "address_prefix" {
  description = "The destination CIDR or Azure service tag for the route."
  type        = string
}

variable "next_hop_type" {
  description = "The Azure next hop type."
  type        = string

  validation {
    condition = contains(
      ["VirtualNetworkGateway", "VnetLocal", "Internet", "VirtualAppliance", "None"],
      var.next_hop_type
    )
    error_message = "next_hop_type must be VirtualNetworkGateway, VnetLocal, Internet, VirtualAppliance, or None."
  }
}

variable "next_hop_in_ip_address" {
  description = "The next hop IP address when next_hop_type is VirtualAppliance."
  type        = string
  default     = null
}

variable "timeouts" {
  description = "Optional custom timeouts for the route."
  type = object({
    create = optional(string)
    read   = optional(string)
    update = optional(string)
    delete = optional(string)
  })
  default = null
}
