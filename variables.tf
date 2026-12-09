variable "account_regions" {
  description = <<EOT
Map of account_regions, attributes below
Required:
    - enabled
    - region_name
Optional:
    - account_id
    - timeouts (block):
        - create (optional)
        - update (optional)
EOT

  type = map(object({
    enabled     = bool
    region_name = string
    account_id  = optional(string)
    timeouts = optional(object({
      create = optional(string)
      update = optional(string)
    }))
  }))
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

