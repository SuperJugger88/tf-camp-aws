module "mystique" {
  source  = "terraform-aws-modules/route53/aws"
  version = "~> 6.0"

  name          = var.domain_name
  comment       = "Public DNS for ${var.project_name} mystique-server (ap-southeast-2)"
  force_destroy = true

  records = merge(local.apex_record, local.subdomain_records)

  tags = merge(local.common_tags, { Name = var.domain_name })
}
