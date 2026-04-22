variable "cloudflare_api_token" {
  description = "The Cloudflare API Token"
  type        = string
  sensitive   = true
}

variable "zone_id" {
  description = "The Cloudflare Zone ID for your.domain"
  type        = string
}

variable "dns_records" {
  description = "Map of DNS records for your.domain"
  type = map(object({
    name     = string
    type     = string
    content  = string   
    proxied  = bool
    priority = optional(number)
  }))
}
