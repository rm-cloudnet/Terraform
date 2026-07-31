provider "google" {
  project = "project-d4d46903-1d27-4235-a4b"
  region = "us-east1"
}



resource "google_compute_instance" "default" {
  name         = "my-instance"
  machine_type = "e2-micro"
  zone = "us-east1-b"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"
    }
  }
  
  network_interface {
    network = "default"
    access_config {
    
    }
  }
}

