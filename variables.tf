variable "frontdoor_custom_https_configurations" {
  description = <<EOT
Map of frontdoor_custom_https_configurations, attributes below
Required:
    - custom_https_provisioning_enabled
    - frontend_endpoint_id
Optional:
    - custom_https_configuration (block):
        - azure_key_vault_certificate_secret_name (optional)
        - azure_key_vault_certificate_secret_version (optional)
        - azure_key_vault_certificate_vault_id (optional)
        - certificate_source (optional)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    custom_https_provisioning_enabled = bool
    frontend_endpoint_id              = string
    custom_https_configuration = optional(object({
      azure_key_vault_certificate_secret_name    = optional(string)
      azure_key_vault_certificate_secret_version = optional(string)
      azure_key_vault_certificate_vault_id       = optional(string)
      certificate_source                         = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

