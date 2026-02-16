terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "3.6.2" # Crucial pour ton Arch Linux
    }
  }
}

# Image unique pour tout le module
resource "docker_image" "this" {
  name         = var.image_name
  keep_locally = false
}

# Création multiple via le paramètre count
resource "docker_container" "this" {
  count      = var.container_count
  name       = "mon-instance-${count.index}"
  image      = docker_image.this.image_id
  memory     = var.memory_limit
  privileged = var.is_privileged

  ports {
    internal = 80
    # Calcul dynamique du port : port_de_départ + index actuel
    external = var.starting_port + count.index
  }
}
