variable "network_manager_verifier_workspace_reachability_analysis_intents" {
  description = <<EOT
Map of network_manager_verifier_workspace_reachability_analysis_intents, attributes below
Required:
    - destination_resource_id
    - name
    - source_resource_id
    - verifier_workspace_id
    - ip_traffic (block):
        - destination_ips (required)
        - destination_ports (required)
        - protocols (required)
        - source_ips (required)
        - source_ports (required)
Optional:
    - description
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    destination_resource_id = string
    name                    = string
    source_resource_id      = string
    verifier_workspace_id   = string
    description             = optional(string)
    ip_traffic = object({
      destination_ips   = list(string)
      destination_ports = list(string)
      protocols         = list(string)
      source_ips        = list(string)
      source_ports      = list(string)
    })
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.network_manager_verifier_workspace_reachability_analysis_intents : (
        can(regex("^[a-zA-Z0-9\\_\\.\\-]{1,64}$", v.name))
      )
    ])
    error_message = "`name` must be between 1 and 64 characters long and can only contain letters, numbers, underscores(_), periods(.), and hyphens(-)."
  }
  validation {
    condition = alltrue([
      for k, v in var.network_manager_verifier_workspace_reachability_analysis_intents : (
        (can(regex("^(/[^/]+/[^/]+)+$", v.source_resource_id))) || (can(regex("^(/[^/]+/[^/]+)+$", v.source_resource_id))) || (can(regex("^(/[^/]+/[^/]+)+$", v.source_resource_id)))
      )
    ])
    error_message = "any of: must be a valid Azure resource ID; must be a valid Azure resource ID; must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_manager_verifier_workspace_reachability_analysis_intents : (
        (can(regex("^(/[^/]+/[^/]+)+$", v.destination_resource_id))) || (can(regex("^(/[^/]+/[^/]+)+$", v.destination_resource_id))) || (can(regex("^(/[^/]+/[^/]+)+$", v.destination_resource_id))) || (can(regex("^(/[^/]+/[^/]+)+$", v.destination_resource_id))) || (can(regex("^(/[^/]+/[^/]+)+$", v.destination_resource_id))) || (can(regex("^(/[^/]+/[^/]+)+$", v.destination_resource_id)))
      )
    ])
    error_message = "any of: must be a valid Azure resource ID; must be a valid Azure resource ID; must be a valid Azure resource ID; must be a valid Azure resource ID; must be a valid Azure resource ID; must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_manager_verifier_workspace_reachability_analysis_intents : (
        alltrue([for x in v.ip_traffic.protocols : contains(["Any", "ICMP", "TCP", "UDP"], x)])
      )
    ])
    error_message = "must be one of: \"Any\", \"ICMP\", \"TCP\", \"UDP\""
  }
  validation {
    condition = alltrue([
      for k, v in var.network_manager_verifier_workspace_reachability_analysis_intents : (
        v.description == null || (length(v.description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 12 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

