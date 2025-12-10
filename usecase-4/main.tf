#Create a custom VPC and firewall rule, then attach to a VM.
provider "google" {
    project = "academic-veld-465813-n7"
    region = "us-south1"
    zone = "us-south1-c" 
}
resource "google_compute_network" "vpc" {
  name ="my-network"
 auto_create_subnetworks = false
  
}
resource "google_compute_subnetwork" "subnet" {
    name = "subnet"
    ip_cidr_range = "10.0.0.0/16"
    region = "us-south1"
    network = google_compute_network.vpc.id
  
}
resource "google_compute_firewall" "allow-ssh-http" {
    name = "allow-ssh-htttp"
    network = google_compute_network.vpc.id
    allow {
      ports = ["22","80"]
      protocol = "tcp"
    }
    target_tags = ["web-vm"]
    source_ranges = ["0.0.0.0/0"]
  
}
resource "google_compute_address" "static-ip" {
    name = "my-static-ip"
    region = "us-south1"
  
}
resource "google_compute_instance" "vm" {
    name = "vm1"
    zone = "us-south1-c"
    machine_type = "e2-small"
    boot_disk {
      initialize_params {
        image = "debian-cloud/debian-12"
      }
    }
    network_interface {
    
      subnetwork = google_compute_subnetwork.subnet.id
      access_config {
        nat_ip = google_compute_address.static-ip.address
      }
    }
    metadata_startup_script = file("./statup.sh")
    
}
