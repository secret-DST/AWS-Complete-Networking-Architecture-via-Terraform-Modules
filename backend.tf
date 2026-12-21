terraform {
  backend "s3" {
    bucket       = "terraform-state-storage-vpc-demo"
    key          = "dev/modules.tfstate"
    region       = "eu-west-2"
    use_lockfile = true
    encrypt      = true
  }
}