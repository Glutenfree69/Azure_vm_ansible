# AJOUT : Output pour afficher l'IP publique
output "public_ip_address" {
  value       = azurerm_public_ip.sarkozy.ip_address
  description = "The public IP address of the VM"
}