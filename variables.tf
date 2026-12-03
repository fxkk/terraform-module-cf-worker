
variable "account_id" {
  description = "Cloudflare account ID of the demo account."
  type        = string
}

variable "worker_name" {
  description = "Name prefix for the Worker. A random 6-character hex suffix is appended, so the module can be deployed many times to the same account."
  type        = string
  default     = "hello-demo"

  validation {
    # Final name is "<worker_name>-<6 hex>" and must fit a 63-character DNS label.
    condition     = can(regex("^[a-z0-9]([a-z0-9-]{0,54}[a-z0-9])?$", var.worker_name))
    error_message = "worker_name must be 1-56 characters, lowercase letters, digits and hyphens, and must not start or end with a hyphen."
  }
}

variable "message" {
  description = "Text the API returns in its JSON response."
  type        = string
  default     = "Hello from Terraform"
}

variable "workers_dev_subdomain" {
  description = "Your account's workers.dev subdomain."
  type        = string
}