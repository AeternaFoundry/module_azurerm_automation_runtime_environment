variable "automation_runtime_environments" {
  description = <<EOT
Map of automation_runtime_environments, attributes below
Required:
    - automation_account_id
    - location
    - name
    - runtime_language
    - runtime_version
Optional:
    - description
    - runtime_default_packages
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    automation_account_id    = string
    location                 = string
    name                     = string
    runtime_language         = string
    runtime_version          = string
    description              = optional(string)
    runtime_default_packages = optional(map(string))
    tags                     = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.automation_runtime_environments : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_runtime_environments : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_runtime_environments : (
        can(regex("^(/[^/]+/[^/]+)+$", v.automation_account_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_runtime_environments : (
        contains(["Python", "PowerShell"], v.runtime_language)
      )
    ])
    error_message = "must be one of: \"Python\", \"PowerShell\""
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_runtime_environments : (
        length(v.runtime_version) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_runtime_environments : (
        v.description == null || (length(v.description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_runtime_environments : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

