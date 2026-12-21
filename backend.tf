terraform {
  backend "s3" {
    bucket       = "BUCKET NAME" # add your bucket name here
    key          = "PATH/TO/STATEFILE" # specify path to state file
    region       = "eu-west-2"
    use_lockfile = true
    encrypt      = true
  }
}
