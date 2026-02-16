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


resource "docker_container" "this" {
  count      = var.container_count
  name       = "mon-instance-${count.index}"
  image      = docker_image.this.image_id
  memory     = var.memory_limit
  privileged = var.is_privileged

  # Commande pour injecter le nom dans l'index.html puis lancer Nginx
  command = [
    "sh", "-c", 
    "echo '<h1>Bienvenue sur le conteneur : mon-instance-${count.index}</h1>' > /usr/share/nginx/html/index.html && nginx -g 'daemon off;'"
  ]

  ports {
    internal = 80
    external = var.starting_port + count.index
  }
}
