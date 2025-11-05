###cloud vars
variable "cloud_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/cloud/get-id"
}

variable "folder_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/folder/get-id"
}

variable "default_zone" {
  type        = string
  default     = "ru-central1-a"
  description = "https://cloud.yandex.ru/docs/overview/concepts/geo-scope"
}
variable "default_cidr" {
  type        = list(string)
  default     = ["10.0.1.0/24"]
  description = "https://cloud.yandex.ru/docs/vpc/operations/subnet-create"
}

variable "vpc_name" {
  type        = string
  default     = "develop"
  description = "VPC network&subnet name"
}

variable "vm_name" {
  type = string
  default = "web"
}

variable "vm_resources" {
  type = map(object({
    cores = number
    memory = number
    core_fraction = number
  }))
  default = {
    web = {
      cores = 2
      memory = 1
      core_fraction = 20
    }
  }
}

variable "vms_ssh_root_key" {
  type = string
  default = "~/.ssh/yc-vm-1.pub"
}

variable "disk_type" {
  type = string
  default = "network-hdd"
}

variable "vm_storage_name" {
  type = string
  default = "storage"
}

variable "platform" {
  type = string
  default = "standard-v3"
}

variable "image_name" {
  type = string
  default = "ubuntu-2004-lts"
}
