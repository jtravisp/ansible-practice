variable "do_token" {
  description = "DigitalOcean API token"
  type        = string
  sensitive   = true
}

variable "region" {
  type    = string
  default = "nyc3"
}

variable "size" {
  type    = string
  default = "s-1vcpu-1gb"
}

variable "my_ip" {
  type        = string
  description = "Your public IP for SSH access, CIDR form"
    sensitive   = true
}

variable "ssh_public_key" {
  type        = string
  description = "Public key contents, not a path"
}
