variable "image_name" {
  type    = string
  default = "nginx:latest"
}

variable "container_count" {
  type    = number
  default = 1
}

variable "memory_limit" {
  type    = number
  default = 512
}

variable "is_privileged" {
  type    = bool
  default = false
}

variable "starting_port" {
  type    = number
  default = 8000
}
