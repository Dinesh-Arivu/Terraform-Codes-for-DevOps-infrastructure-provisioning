provider "google" {
  project = "my-gcp-project"
  region  = "us-central1"
}

# VPC Network
resource "google_compute_network" "vpc_network" {
  name = "dev-network"
}

# Subnet
resource "google_compute_subnetwork" "subnet" {
  name          = "dev-subnet"
  ip_cidr_range = "10.0.1.0/24"
  region        = "us-central1"
  network       = google_compute_network.vpc_network.self_link
}

# Firewall rule to allow SSH & HTTP
resource "google_compute_firewall" "default" {
  name    = "allow-ssh-http"
  network = google_compute_network.vpc_network.self_link

  allow {
    protocol = "tcp"
    ports    = ["22", "80"]
  }

  source_ranges = ["0.0.0.0/0"]
}

# Compute Instance
resource "google_compute_instance" "vm_instance" {
  name         = "dev-vm"
  machine_type = "e2-micro"
  zone         = "us-central1-a"

  boot_disk {
    initialize_params {
      image = "ubuntu-os-cloud/ubuntu-2204-lts"
    }
  }

  network_interface {
    network    = google_compute_network.vpc_network.self_link
    subnetwork = google_compute_subnetwork.subnet.self_link
    access_config {} # creates a public IP
  }
}

# Output the VM public IP
output "instance_ip" {
  value = google_compute_instance.vm_instance.network_interface[0].access_config[0].nat_ip
}
