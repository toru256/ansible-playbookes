variable "yandex_token" {
  description = "###"
  type        = string
  sensitive   = true
}

variable "cloud_id" {
  description = "###"
  type        = string
}

variable "folder_id" {
  description = "###"
  type        = string
}

variable "zone" {
  description = "Yandex Cloud Zone"
  type        = string
  default     = "ru-central1-a"
}

variable "image_id" {
  description = "Ubuntu image ID"
  type        = string
  default     = "fd8kc2n656prni2cimp5"
}

variable "ssh_public_key_path" {
  description = "Path to SSH public key"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}

variable "vpc_cidr_block" {
  description = "CIDR block for VPC"
  type        = string
  default     = "192.168.20.0/24"
}
