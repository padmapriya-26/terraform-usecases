terraform {
  backend "gcs" {
    bucket= "dockerbucket26"
    prefix = "file"
    
  }
}
provider "google" {
    project = "academic-veld-465813-n7"
    region = "us-east1"
  
}
resource "google_compute_instance" "vm-1" {
    name = "vm-1"
    
}