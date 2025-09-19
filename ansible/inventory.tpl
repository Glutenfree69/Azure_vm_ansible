[sarkozy]
%{ for vm in vms ~}
${vm.name} ansible_host=${vm.ip} ansible_user=${vm.user} ansible_ssh_private_key_file=~/.ssh/id_ed25519
%{ endfor ~}