# stacks/dns — Route 53 public zone for mystique-server

Creates a public hosted zone via `terraform-aws-modules/route53/aws ~> 6.0`
and A records pointing at `stacks/ec2` `public_ip` (mystique-server).

Default zone: **`mystique.io`**

| Record | Purpose |
|---|---|
| `mystique.io` | apex → mystique-server |
| `au.mystique.io` | Australia label (ap-southeast-2) |
| `syd.mystique.io` | Sydney shorthand |
| `vpn.mystique.io` | mystique-vpn / QUIC entry |

## Free Tier caveat

`Route 53 Domains` (buy/register domain **inside** AWS) returns
`AccessDeniedException` on Free Tier. This stack only creates the
**hosted zone + records** (~$0.50/mo).

Buy the domain elsewhere (Porkbun / Cloudflare / Namecheap), then set
the registrar NS to `terraform output name_servers`.

`.au` / `.com.au` often need Australian eligibility — `.io` is simpler.

```bash
cd stacks/dns
terraform init && terraform apply
terraform output name_servers
# paste NS at the registrar for mystique.io
```

Depends on `stacks/ec2` remote state (mystique public IP).
