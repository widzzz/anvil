provider "cloudflare" {
  api_token = var.cloudflare_api_token
}

module "cloudflare_routing" {
  source      = "../../modules/cloudflare-dns"
  zone_id     = var.zone_id
  dns_records = var.dns_records
}
