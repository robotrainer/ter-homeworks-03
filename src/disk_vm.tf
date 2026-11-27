resource "yandex_compute_disk" "disks" {
  count = var.vm_disk.count

  name     = "${var.vm_disk.name_prefix}-${count.index}"
  type     = var.vm_disk.type
  zone     = var.zones.ru-central1-a
  image_id = data.yandex_compute_image.ubuntu.id
  size     = var.vm_disk.size
}

resource "yandex_compute_instance" "storage" {
  name                      = var.vm_storage_name
  hostname                  = var.vm_storage_name
  platform_id               = var.vm_platform_ids.web.id
  zone                      = var.zones.ru-central1-a
  allow_stopping_for_update = true

  resources {
    cores         = var.vm_resources.cores
    memory        = var.vm_resources.memory
    core_fraction = var.vm_resources.core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.image_id
      type     = var.vm_disk.type
      size     = var.vm_resources.disk_volume
    }
  }

  dynamic "secondary_disk" {
    for_each = yandex_compute_disk.disks

    content {
      disk_id     = secondary_disk.value.id
      auto_delete = true
    }
  }

  scheduling_policy {
    preemptible = true
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.develop.id
    security_group_ids = [yandex_vpc_security_group.example.id]
    nat                = true
  }

  metadata = {
    serial-port-enable = local.metadata.serial_port_enable
    ssh-keys           = "${local.metadata.ssh_user}:${local.metadata.ssh_key}"
  }
}