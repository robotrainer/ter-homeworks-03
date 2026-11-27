output "output" {
  value = concat(
    [for web in yandex_compute_instance.web[*] : { name = web.name, id = web.id, fqdn = web.fqdn }],
    [for db in yandex_compute_instance.db : { name = db.name, id = db.id, fqdn = db.fqdn }],
    [for storage in yandex_compute_instance.storage[*] : { name = storage.name, id = storage.id, fqdn = storage.fqdn }],
  )
}