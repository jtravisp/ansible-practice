resource "digitalocean_ssh_key" "this" {
  name       = "ansible-practice"
  public_key = var.ssh_public_key
}

resource "digitalocean_droplet" "web" {
  name     = "ansible-web-01"
  image    = "ubuntu-24-04-x64"
  region   = var.region
  size     = var.size
  ssh_keys = [digitalocean_ssh_key.this.fingerprint]
  tags     = ["ansible-practice", "web"]
}

resource "digitalocean_firewall" "web" {
  name        = "ansible-practice-fw"
  droplet_ids = [digitalocean_droplet.web.id]

  inbound_rule {
    protocol         = "tcp"
    port_range       = "22"
    source_addresses = [var.my_ip]
  }

  inbound_rule {
    protocol         = "tcp"
    port_range       = "80"
    source_addresses = ["0.0.0.0/0", "::/0"]
  }

  outbound_rule {
    protocol              = "tcp"
    port_range            = "1-65535"
    destination_addresses = ["0.0.0.0/0", "::/0"]
  }

  outbound_rule {
    protocol              = "udp"
    port_range            = "1-65535"
    destination_addresses = ["0.0.0.0/0", "::/0"]
  }
}
