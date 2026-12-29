terraform {
  backend "s3" {
    bucket       = "shopsphere-tfstate-805779180306"
    key          = "terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
  }
}
