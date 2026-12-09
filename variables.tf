variable "automation_connection_service_principals" {
  description = <<EOT
Map of automation_connection_service_principals, attributes below
Required:
    - application_id
    - automation_account_name
    - certificate_thumbprint
    - name
    - resource_group_name
    - subscription_id
    - tenant_id
Optional:
    - description
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    application_id          = string
    automation_account_name = string
    certificate_thumbprint  = string
    name                    = string
    resource_group_name     = string
    subscription_id         = string
    tenant_id               = string
    description             = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.automation_connection_service_principals : (
        can(regex("^[\\w\\-]{1,128}$", v.name))
      )
    ])
    error_message = "contain only letters, numbers hyphens and underscore. The value must be between 1 and 128 characters long"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_connection_service_principals : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_connection_service_principals : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_connection_service_principals : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_connection_service_principals : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_connection_service_principals : (
        can(regex("^[0-9a-zA-Z][-0-9a-zA-Z]{4,48}[0-9a-zA-Z]$", v.automation_account_name))
      )
    ])
    error_message = "The account name must start with a letter or number.  The account name can contain letters, numbers, and dashes. The final character must be a letter or a number. The account name length must be from 6 to 50 characters."
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_connection_service_principals : (
        can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.application_id))
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_connection_service_principals : (
        length(v.certificate_thumbprint) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_connection_service_principals : (
        can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.subscription_id))
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_connection_service_principals : (
        can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.tenant_id))
      )
    ])
    error_message = "must be a valid UUID"
  }
}

