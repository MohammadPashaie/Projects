provider "vsphere" {
  user                 = "root"                # یوزر ESXi (معمولاً root)
  password             = "پسورد-ESXi"          # پسورد ESXi
  vsphere_server       = "192.168.1.20"        # IP یا hostname سرور ESXi
  allow_unverified_ssl = true
}

resource "vsphere_virtual_machine" "vm" {
  name             = "my-vm"                  # اسم ماشین مجازی
  resource_pool_id = "resgroup-8"             # ID یا path ری‌سورس پول ESXi
  datastore_id     = "datastore-12"           # ID یا اسم دیتاستور

  num_cpus = 2
  memory   = 2048
  guest_id = "ubuntu64Guest"                  # نوع سیستم‌عامل (برای Ubuntu 64-bit)

  network_interface {
    network_id = "network-14"                 # ID یا اسم شبکه روی ESXi
  }

  disk {
    label = "disk0"
    size  = 20                                # دیسک ۲۰ گیگ
  }
}
