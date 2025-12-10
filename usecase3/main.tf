# Create a VM that must deploy the website at time of creation
provider "google" {
    project = "academic-veld-465813-n7"
    region = "us-south1"  
}
resource "google_compute_instance" "vm" {
    name = "vme"
    zone = "us-south1-c"
    machine_type = "e2-micro"
    boot_disk {
      initialize_params {
        image = "debian-cloud/debian-11"
      }
    }
    network_interface {
      network = "default"
      access_config {
        //
      }
    }

      # Read script from file
    metadata_startup_script = file("${path.module}/startupscript.sh")
    tags = ["http-server"]  
}
resource "google_compute_firewall" "default_allow_http" {
    name = "allow-http"
    network = "default"
    allow {
      ports = ["80"]
      protocol = "tcp"
    }
    target_tags = ["http-server"]
    source_ranges = ["0.0.0.0/0"]
  
}