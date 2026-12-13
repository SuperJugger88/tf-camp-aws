data "terraform_remote_state" "ec2" {
  backend = "s3"
  config = {
    bucket  = var.state_bucket
    key     = var.ec2_state_key
    region  = var.aws_region
    profile = var.aws_profile
  }
}
