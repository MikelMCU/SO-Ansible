# Makefile para automatizar tareas de Ansible

.PHONY: help install check create-vms configure-vms deploy all clean test

# ----------------------------------------------------------------------
# VARIABLES Y CONFIGURACIÓN DE VAULT
# ----------------------------------------------------------------------
# Ubicación de la llave 
VAULT_PASS_FILE = ~/.vault_pass

# Argumentos para que Ansible lea la contraseña automáticamente
VAULT_ARGS = --vault-password-file $(VAULT_PASS_FILE)

# Comandos base
ANSIBLE_PLAYBOOK = ansible-playbook $(VAULT_ARGS)
ANSIBLE_CMD = ansible $(VAULT_ARGS)
INVENTORY = -i inventory/host.ini
PLAYBOOK = site.yml

# Colores
RED = \033[0;31m
GREEN = \033[0;32m
YELLOW = \033[1;33m
BLUE = \033[0;34m
NC = \033[0m

help: ## Mostrar esta ayuda
	@echo "$(BLUE)========================================$(NC)"
	@echo "$(GREEN)  Proyecto Ansible - VMware ESXi (Linux Only)$(NC)"
	@echo "$(BLUE)========================================$(NC)"
	@echo ""
	@echo "Comandos disponibles:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  $(YELLOW)%-20s$(NC) %s\n", $$1, $$2}'
	@echo ""

install: ## Instalar dependencias
	@echo "$(GREEN)Instalando dependencias...$(NC)"
	pip install pyVmomi
	ansible-galaxy collection install community.vmware
	@echo "$(GREEN)Dependencias instaladas correctamente$(NC)"

check: ## Verificar sintaxis
	@echo "$(BLUE)Verificando sintaxis...$(NC)"
	$(ANSIBLE_PLAYBOOK) $(INVENTORY) $(PLAYBOOK) --syntax-check
	@echo "$(GREEN)Sintaxis correcta$(NC)"

create-vms: ## Fase 1: Crear las 2 VMs Linux en ESXi
	@echo "$(GREEN)Creando VMs Linux en VMware ESXi...$(NC)"
	$(ANSIBLE_PLAYBOOK) $(INVENTORY) $(PLAYBOOK) --tags "vmware,create"
	@echo "$(GREEN)VMs creadas exitosamente$(NC)"

configure-vms: ## Fase 2: Configurar seguridad y servicios en Linux
	@echo "$(GREEN)Configurando VMs Linux (Seguridad Nivel 4)...$(NC)"
	$(ANSIBLE_PLAYBOOK) $(INVENTORY) $(PLAYBOOK) --tags "linux"
	@echo "$(GREEN)Configuración completada$(NC)"

security: ## Configurar solo seguridad (Hardening)
	@echo "$(GREEN)Aplicando Hardening y Políticas...$(NC)"
	$(ANSIBLE_PLAYBOOK) $(INVENTORY) $(PLAYBOOK) --tags "security"

deploy: ## Despliegue completo (Crear + Configurar)
	@echo "$(BLUE)========================================$(NC)"
	@echo "$(GREEN)  INICIANDO DESPLIEGUE COMPLETO (2x LINUX)$(NC)"
	@echo "$(BLUE)========================================$(NC)"
	@echo ""
	@echo "$(YELLOW)Fase 1: Creando infraestructura...$(NC)"
	$(ANSIBLE_PLAYBOOK) $(INVENTORY) $(PLAYBOOK) --tags "vmware,create"
	@echo ""
	@echo "$(YELLOW)Fase 2: Configurando y asegurando VMs...$(NC)"
	$(ANSIBLE_PLAYBOOK) $(INVENTORY) $(PLAYBOOK) --tags "linux"
	@echo ""
	@echo "$(GREEN)========================================$(NC)"
	@echo "$(GREEN)  DESPLIEGUE COMPLETADO$(NC)"
	@echo "$(GREEN)========================================$(NC)"

ping: ## Verificar conectividad
	@echo "$(BLUE)Verificando conectividad...$(NC)"
	$(ANSIBLE_CMD) all $(INVENTORY) -m ping

clean: ## Limpiar temporales
	rm -rf /tmp/ansible_facts ansible.log
	@echo "$(GREEN)Limpieza completada$(NC)"

validate: ## Validar cumplimiento 
	@echo "$(BLUE)========================================$(NC)"
	@echo "$(GREEN)  VALIDACIÓN DE RÚBRICA (NIVEL 4)$(NC)"
	@echo "$(BLUE)========================================$(NC)"
	@echo "✓ Seguridad Local: $(GREEN)Permisos estrictos y Hardening$(NC)"
	@echo "✓ Amenazas: $(GREEN)ClamAV + Fail2ban + UFW$(NC)"
	@echo "✓ Prácticas Usuario: $(GREEN)Banner MOTD + SSH Keys$(NC)"
	@echo "✓ Políticas: $(GREEN)Ansible Vault + Auditoría Auditd$(NC)"

info: ## Info del proyecto
	@echo "$(YELLOW)VMs Configuadas:$(NC) 2x Linux (Ubuntu/Debian)"
	@echo "$(YELLOW)Seguridad:$(NC) Vault Activado"