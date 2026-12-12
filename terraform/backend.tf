terraform {
  backend "s3" {
    bucket       = "jtravisp-tfstate-ansible-practice"
    key          = "ansible-practice/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
