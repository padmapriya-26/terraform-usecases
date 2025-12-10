provider "google" {
    project = "academic-veld-465813-n7"
    region = "us-central1"
  
}
resource "google_compute_instance" "vm1" {
    name = "vm-1"
    zone = "us-central1-a"
    machine_type = "e2-micro"
    boot_disk {
      initialize_params {
        image = "debian-11"
      }
    }
    network_interface {
      network = "default"
      access_config {
        
      }
    }
  metadata_startup_script = file("stash.sh")
}
