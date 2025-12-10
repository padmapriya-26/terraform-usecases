#Create two VM’s each VM in different project.
provider "google" {
    alias = "project1"
    project = "academic-veld-465813-n7"
    region = "us-central1"
  
}
provider "google" {
    alias = "project2"
    project = "terraform-471709"
    region = "us-central1"
  
}
resource "google_compute_instance" "vm" {
    provider = google.project1
    name = "vm-1"
    zone = "us-central1-a"
    machine_type = "e2-micro"
    boot_disk {
      initialize_params {
        image = "debian-cloud/debian-12"

      }
    }
    network_interface {
      network = "default"
    }
  
}
resource "google_compute_instance" "vme" {
    provider = google.project2
    name = "vm-2"
    zone = "us-central1-a"
    machine_type = "e2-small"
    boot_disk {
      initialize_params {
        image = "debian-cloud/debian-12"

      }
    }
    network_interface {
      network = "default"
    }
  
}

