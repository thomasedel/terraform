variable "image_name" {
  type        = string
  default     = "nginx:latest"
  description = "L'image Docker à utiliser (doit être basée sur Nginx pour que la commande fonctionne)."
}

variable "container_count" {
  type        = number
  default     = 1
  description = "Nombre de conteneurs à créer (entre 1 et 5)."

  validation {
    # La condition doit être vraie pour que la validation passe
    condition     = var.container_count >= 1 && var.container_count <= 5
    error_message = "Le nombre de conteneurs doit être compris entre 1 et 5 inclus."
  }
}

variable "memory_limit" {
  type        = number
  default     = 512
  description = "Limite de mémoire en Mo. Minimum 128Mo conseillé."

  validation {
    condition     = var.memory_limit >= 128
    error_message = "La limite de mémoire doit être d'au moins 128 Mo pour assurer la stabilité de Nginx."
  }
}

variable "starting_port" {
  type        = number
  default     = 8000
  description = "Port de départ pour le mapping externe."

  validation {
    condition     = var.starting_port > 1024 && var.starting_port < 65000
    error_message = "Le port de départ doit être un port non-privilégié (supérieur à 1024)."
  }
}

variable "is_privileged" {
  type    = bool
  default = false
}
