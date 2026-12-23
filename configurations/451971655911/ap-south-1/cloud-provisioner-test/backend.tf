terraform {
  backend "s3" {
    bucket       = "cloud-provisioner-terraform-state-451971655911"
    key          = "451971655911/ap-south-1/cloud-provisioner-test/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
