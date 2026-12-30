terraform {
  backend "s3" {
    bucket       = "cloud-provisioner-terraform-state-826288092166"
    key          = "826288092166/ap-south-1/prod/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
