terraform {
  backend "s3" {
    bucket       = "zuriel-terraform-state-lab-2026"
    key          = "terraform.tfstate"
    region       = "eu-north-1"
    encrypt      = true
    use_lockfile = true
  }
}
