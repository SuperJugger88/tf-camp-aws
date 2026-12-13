locals {
  mystique_public_ip = data.terraform_remote_state.ec2.outputs.public_ip

  subdomain_records = {
    for name in var.subdomains : name => {
      name    = name
      type    = "A"
      ttl     = var.record_ttl
      records = [local.mystique_public_ip]
    }
  }

  apex_record = var.create_apex_record ? {
    apex = {
      full_name = var.domain_name
      type      = "A"
      ttl       = var.record_ttl
      records   = [local.mystique_public_ip]
    }
  } : {}

  common_tags = merge(var.tags, {
    Project   = var.project_name
    ManagedBy = "terraform"
    Stack     = "dns"
  })
}
