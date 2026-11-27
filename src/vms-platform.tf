variable "vm_image_family" {
  type    = string
  default = "ubuntu-2004-lts"
}

variable "vm_platform_ids" {
  type = map(object({
    id : string
  }))
  default = {
    web : {
      id = "standard-v3"
    },
    db : {
      id = "standard-v2"
    }
  }
}

variable "vm_name_prefix" {
  type    = string
  default = "web"
}

variable "vm_storage_name" {
  type    = string
  default = "storage"
}

variable "vm_disk" {
  type = object({
    count : number
    name_prefix : string,
    type : string,
    size : number
  })
  default = {
    count       = 3
    name_prefix = "disk"
    type        = "network-hdd"
    size        = 5
  }
}

variable "vm_resources" {
  type = object({
    count : number
    cores : number,
    memory : number,
    core_fraction : number,
    disk_volume : number
  })
  default = {
    count         = 2
    cores         = 2
    memory        = 1
    core_fraction = 20
    disk_volume   = 5
  }
}

variable "each_vm" {
  type = list(object({ vm_name : string, cpu : number, ram : number, disk_volume : number, core_fraction : number }))
  default = [{
    vm_name       = "main"
    cpu           = 2
    ram           = 2
    core_fraction = 20
    disk_volume   = 10
    },
    {
      vm_name       = "replica"
      cpu           = 2
      ram           = 1
      core_fraction = 5
      disk_volume   = 5
  }]
}