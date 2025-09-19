# Génère l'inventory ansible
resource "local_file" "ansible_inventory" {
  content = templatefile("${path.module}/ansible/inventory.tpl", {
    vms = [{
      name = "sarkozy-vm"
      ip   = azurerm_public_ip.sarkozy.ip_address
      user = "adminuser"
    }]
  })
  filename = "ansible/inventory.ini"
}