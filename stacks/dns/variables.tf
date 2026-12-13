variable "project_name" {
  type    = string
  default = "tf-learn"
}

variable "domain_name" {
  description = "Public domain for the Route53 hosted zone (buy outside AWS Free Tier — Domains API is blocked). Example: mystique.io"
  type        = string
  default     = "mystique.io"
}

variable "create_apex_record" {
  description = "Create A record on the zone apex (mystique.io → mystique-server)"
  type        = bool
  default     = true
}

variable "subdomains" {
  description = "Subdomains that point at mystique-server public IP"
  type        = list(string)
  default     = ["au", "vpn", "syd"]
}

variable "record_ttl" {
  type    = number
  default = 60
}

variable "tags" {
  type = map(string)
  default = {
    Environment = "dev"
  }
}

variable "state_bucket" {
  type    = string
  default = "tf-state-andrei-ivanov-2026"
}

variable "ec2_state_key" {
  type    = string
  default = "learning/ec2/terraform.tfstate"
}

variable "aws_region" {
  type    = string
  default = "ap-southeast-2"
}

variable "aws_profile" {
  type    = string
  default = "terraform-aws"
}
