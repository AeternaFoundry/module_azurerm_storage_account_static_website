variable "storage_account_static_websites" {
  description = <<EOT
Map of storage_account_static_websites, attributes below
Required:
    - storage_account_id
Optional:
    - error_404_document
    - index_document
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    storage_account_id = string
    error_404_document = optional(string)
    index_document     = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.storage_account_static_websites : (
        can(regex("^(/[^/]+/[^/]+)+$", v.storage_account_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_account_static_websites : (
        v.error_404_document == null || (length(v.error_404_document) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_account_static_websites : (
        v.index_document == null || ((!strcontains(v.index_document, "/")) && (length(v.index_document) >= 3 && length(v.index_document) <= 255))
      )
    ])
    error_message = "all of: must not contain any of: /; must be between 3 and 255 characters"
  }
}

