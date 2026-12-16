output "domain_name" {
  value = var.domain_name
}

output "zone_id" {
  value = module.mystique.id
}

output "name_servers" {
  description = "Set these NS at your registrar (Porkbun/Cloudflare/Namecheap). Route53 Domains registration is unavailable on Free Tier."
  value       = module.mystique.name_servers
}

output "fqdns" {
  description = "Names that resolve to mystique-server public IP"
  value = concat(
    var.create_apex_record ? [var.domain_name] : [],
    [for s in var.subdomains : "${s}.${var.domain_name}"]
  )
}

output "mystique_public_ip" {
  value = local.mystique_public_ip
}
