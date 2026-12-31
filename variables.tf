variable "cosmosdb_restorable_database_accounts_lookup" {
  description = <<EOT
Map of cosmosdb_restorable_database_accounts_lookup, attributes below
Required:
    - location
    - name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    location = string
    name     = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_restorable_database_accounts_lookup : (
        can(regex("^[-a-z0-9]{3,50}$", v.name))
      )
    ])
    error_message = "must be 3 - 50 characters long, and contain only letters, numbers and hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_restorable_database_accounts_lookup : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
}

