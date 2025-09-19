# Azure VM Deployment with Terraform & Ansible

Un projet simple pour déployer une VM sur Azure avec Terraform et la configurer avec Ansible.

## 🚀 Quick Start

### Prérequis
- [Terraform](https://terraform.io) installé
- [Ansible](https://ansible.com) installé  
- Azure CLI configuré

### Déploiement

2. **Initialise Terraform**
   ```bash
   terraform init
   ```

3. **Déploie la VM**
   ```bash
   terraform apply
   ```

4. **Configure avec Ansible**
   ```bash
   cd ansible
   ansible-playbook -i inventory.ini playbook.yml
   ```

## 📁 Structure

```
├── azure_vm.tf          # Configuration VM Azure
├── terraform.tf         # Providers Terraform
├── local.tf             # Ressources locales
├── outputs.tf           # Outputs Terraform
├── ansible/
│   ├── playbook.yml     # Playbook Ansible
│   ├── inventory.ini    # Inventaire des serveurs
│   └── inventory.tpl    # Template d'inventaire
└── .gitignore
```

## 🛠️ Ce que ça fait

- **Terraform** : Crée une VM Ubuntu sur Azure
- **Ansible** : Installe Docker et configure le serveur
- **Inventaire** : Généré automatiquement par Terraform

## 🧹 Nettoyage

Pour supprimer toute l'infrastructure :
```bash
terraform destroy
```
