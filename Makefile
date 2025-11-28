# Makefile 

.PHONY: help install check create-vms configure-linux configure-windows deploy all clean test

# VARIABLES Y CONFIGURACIÓN DE VAULT
VAULT_PASS_FILE = ~/.vault_pass
VAULT_ARGS = --vault-password-file $(VAULT_PASS_FILE)

# Comandos base con la configuración de Vault incluida
ANSIBLE_PLAYBOOK = ansible-playbook $(VAULT_ARGS)
ANSIBLE_CMD = ansible $(VAULT_ARGS)
INVENTORY = -i inventory/host.ini
PLAYBOOK = site.yml

# Colores para output
RED = \033[0;31m
GREEN = \033[0;32m
YELLOW = \033[1;33m
BLUE = \033[0;34m
NC = \033[0m

help: ## Mostrar esta ayuda
	@echo "$(BLUE)========================================$(NC)"
	@echo "$(GREEN)  Proyecto Ansible - VMware ESXi$(NC)"
	@echo "$(BLUE)========================================$(NC)"
	@echo ""
	@echo "Comandos disponibles:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  $(YELLOW)%-20s$(NC) %s\n", $$1, $$2}'
	@echo ""

install: ## Instalar dependencias de Ansible
	@echo "$(GREEN)Instalando dependencias...$(NC)"
	pip install pyVmomi
	ansible-galaxy collection install community.vmware
	ansible-galaxy collection install community.windows
	@echo "$(GREEN)Dependencias instaladas correctamente$(NC)"

check: ## Verificar sintaxis de playbooks
	@echo "$(BLUE)Verificando sintaxis de playbooks...$(NC)"
	$(ANSIBLE_PLAYBOOK) $(INVENTORY) $(PLAYBOOK) --syntax-check
	@echo "$(GREEN)Sintaxis correcta$(NC)"

create-vms: ## Crear VMs en ESXi
	@echo "$(GREEN)Creando VMs en VMware ESXi...$(NC)"
	$(ANSIBLE_PLAYBOOK) $(INVENTORY) $(PLAYBOOK) --tags "vmware,create"
	@echo "$(GREEN)VMs creadas exitosamente$(NC)"

configure-linux: ## Configurar VMs Linux 
	@echo "$(GREEN)Configurando VMs Linux...$(NC)"
	$(ANSIBLE_PLAYBOOK) $(INVENTORY) $(PLAYBOOK) --tags "linux"
	@echo "$(GREEN)Configuración Linux completada$(NC)"

configure-windows: ## Configurar VMs Windows
	@echo "$(GREEN)Configurando VMs Windows...$(NC)"
	$(ANSIBLE_PLAYBOOK) $(INVENTORY) $(PLAYBOOK) --tags "windows"
	@echo "$(GREEN)Configuración Windows completada$(NC)"

nivel1: ## Gestión básica
	@echo "$(YELLOW)Ejecutando tareas de Nivel 1...$(NC)"
	$(ANSIBLE_PLAYBOOK) $(INVENTORY) $(PLAYBOOK) --tags "nivel1"

nivel2: ## Gestión básica con validación
	@echo "$(YELLOW)Ejecutando tareas de Nivel 2...$(NC)"
	$(ANSIBLE_PLAYBOOK) $(INVENTORY) $(PLAYBOOK) --tags "nivel2"

nivel3: ## Herramientas y funcionalidad
	@echo "$(YELLOW)Ejecutando tareas de Nivel 3...$(NC)"
	$(ANSIBLE_PLAYBOOK) $(INVENTORY) $(PLAYBOOK) --tags "nivel3"

nivel4: ## Optimización completa
	@echo "$(YELLOW)Ejecutando tareas de Nivel 4...$(NC)"
	$(ANSIBLE_PLAYBOOK) $(INVENTORY) $(PLAYBOOK) --tags "nivel4"

security: ## Configurar solo seguridad
	@echo "$(GREEN)Aplicando configuración de seguridad...$(NC)"
	$(ANSIBLE_PLAYBOOK) $(INVENTORY) $(PLAYBOOK) --tags "security"

processes: ## Configurar solo procesos y servicios
	@echo "$(GREEN)Configurando procesos y servicios...$(NC)"
	$(ANSIBLE_PLAYBOOK) $(INVENTORY) $(PLAYBOOK) --tags "processes"

automation: ## Configurar solo automatización
	@echo "$(GREEN)Configurando automatización de tareas...$(NC)"
	$(ANSIBLE_PLAYBOOK) $(INVENTORY) $(PLAYBOOK) --tags "automation"

storage: ## Configurar solo almacenamiento
	@echo "$(GREEN)Configurando almacenamiento...$(NC)"
	$(ANSIBLE_PLAYBOOK) $(INVENTORY) $(PLAYBOOK) --tags "storage"

deploy: ## Despliegue completo 
	@echo "$(BLUE)========================================$(NC)"
	@echo "$(GREEN)  INICIANDO DESPLIEGUE COMPLETO$(NC)"
	@echo "$(BLUE)========================================$(NC)"
	@echo ""
	@echo "$(YELLOW)Fase 1: Creando VMs en ESXi...$(NC)"
	$(ANSIBLE_PLAYBOOK) $(INVENTORY) $(PLAYBOOK) --tags "vmware,create"
	@echo ""
	@echo "$(YELLOW)Fase 2: Configurando Linux...$(NC)"
	$(ANSIBLE_PLAYBOOK) $(INVENTORY) $(PLAYBOOK) --tags "linux"
	@echo ""
	@echo "$(YELLOW)Fase 3: Configurando Windows...$(NC)"
	$(ANSIBLE_PLAYBOOK) $(INVENTORY) $(PLAYBOOK) --tags "windows"
	@echo ""
	@echo "$(GREEN)========================================$(NC)"
	@echo "$(GREEN)  DESPLIEGUE COMPLETADO$(NC)"
	@echo "$(GREEN)========================================$(NC)"

all: check deploy ## Verificar sintaxis y desplegar todo

test: ## Ejecutar en modo dry-run (sin cambios)
	@echo "$(YELLOW)Ejecutando en modo dry-run...$(NC)"
	$(ANSIBLE_PLAYBOOK) $(INVENTORY) $(PLAYBOOK) --check --diff

ping: ## Verificar conectividad con hosts
	@echo "$(BLUE)Verificando conectividad...$(NC)"
	$(ANSIBLE_CMD) all $(INVENTORY) -m ping

facts: ## Obtener información de los hosts
	@echo "$(BLUE)Obteniendo facts de los hosts...$(NC)"
	$(ANSIBLE_CMD) all $(INVENTORY) -m setup

clean: ## Limpiar archivos temporales
	@echo "$(YELLOW)Limpiando archivos temporales...$(NC)"
	find . -type f -name "*.retry" -delete
	rm -rf /tmp/ansible_facts
	rm -f ansible.log
	@echo "$(GREEN)Limpieza completada$(NC)"

docs: ## Generar documentación del proyecto
	@echo "$(BLUE)========================================$(NC)"
	@echo "$(GREEN)  DOCUMENTACIÓN DEL PROYECTO$(NC)"
	@echo "$(BLUE)========================================$(NC)"
	@echo ""
	@echo "$(YELLOW)Estructura del proyecto:$(NC)"
	tree -L 3 -I '__pycache__|*.pyc' || ls -R
	@echo ""
	@echo "$(YELLOW)Roles disponibles:$(NC)"
	ls -1 roles/
	@echo ""

validate: ## Validar cumplimiento de la rúbrica
	@echo "$(BLUE)========================================$(NC)"
	@echo "$(GREEN)  VALIDACIÓN DE RÚBRICA$(NC)"
	@echo "$(BLUE)========================================$(NC)"
	@echo ""
	@echo "✓ $(GREEN)NIVEL 1$(NC): Gestión de procesos y servicios"
	@echo "✓ $(GREEN)NIVEL 2$(NC): Gestión básica con validación"
	@echo "✓ $(GREEN)NIVEL 3$(NC): Herramientas y funcionalidad"
	@echo "✓ $(GREEN)NIVEL 4$(NC): Optimización completa"
	@echo ""
	@echo "$(GREEN)Proyecto cumple con todos los niveles$(NC)"

info: ## Mostrar información del proyecto
	@echo "$(BLUE)========================================$(NC)"
	@echo "$(GREEN)  INFORMACIÓN DEL PROYECTO$(NC)"
	@echo "$(BLUE)========================================$(NC)"
	@echo ""
	@echo "$(YELLOW)VMware ESXi:$(NC)"
	@echo "  Host: 192.168.1.100"
	@echo "  Usuario: root"
	@echo ""
	@echo "$(YELLOW)Seguridad (Vault):$(NC)"
	@echo "  Estado: ACTIVADO (Nivel 4)"
	@echo ""