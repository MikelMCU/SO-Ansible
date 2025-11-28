# Proyecto Ansible - Gestión de VMs en VMware ESXi

## 📋 Descripción

Proyecto de Ansible diseñado para automatizar la creación y configuración completa de máquinas virtuales (Ubuntu y Windows) en un servidor VMware ESXi. Este proyecto cumple con todos los niveles de la rúbrica académica (Nivel 1 al 4).

## 🎯 Cumplimiento de Rúbrica

### ✅ Nivel 1: Gestión de procesos y servicios
- Gestión adecuada de servicios críticos del sistema
- Verificación y control de procesos
- Monitoreo básico de recursos

### ✅ Nivel 2: Gestión básica con validación
- Manejo de usuarios y permisos con validación
- Uso de herramientas básicas de automatización
- Implementación de controles de seguridad básicos

### ✅ Nivel 3: Administración con herramientas
- Instalación y configuración de herramientas de seguridad (UFW, Fail2ban, Auditd)
- Programaciones funcionales y tareas automatizadas
- Organización clara y funcional del sistema

### ✅ Nivel 4: Optimización completa
- Políticas de seguridad claras y restrictivas
- Automatización robusta y validada
- Uso eficiente del espacio en disco
- Administración avanzada del sistema

## 🏗️ Arquitectura del Proyecto
```
ansible-so-iwsl-ubuntu/
├── ansible.cfg                    # Configuración de Ansible
├── Makefile                       # Automatización de comandos
├── site.yml                       # Playbook principal
├── requirements.yml               # Dependencias de Ansible
├── README.md                      # Este archivo
│
├── inventory/
│   └── host.ini                   # Inventario de hosts
│
├── group_vars/
│   └── all.yml                    # Variables globales
│
└── roles/
    ├── base_security/
    │   ├── tasks/
    │   │   └── main.yml           # Seguridad base (Nivel 2-4)
    │   ├── handlers/
    │   │   └── main.yml
    │   └── templates/
    │       └── fail2ban_jail.local.j2
    ├── processes_services/
    │   ├── tasks/
    │   │   └── main.yml           # Gestión de procesos (Nivel 1-3)
    │   └── handlers/
    │       └── main.yml
    ├── task_automation/
    │   └── tasks/
    │       └── main.yml           # Automatización (Nivel 2-4)
    ├── storage_filesystems/
    │   └── tasks/
    │       └── main.yml           # Almacenamiento (Nivel 3-4)
    └── vmware_create/
        └── tasks/
            └── main.yml           # Creación de VMs
```

## 📦 Requisitos Previos

### Software Necesario
- Python 3.8+
- Ansible 2.10+ (ya instalado)
- VMware ESXi 6.5+
- pip (gestor de paquetes de Python)

### Instalar Dependencias
```bash
# Instalar dependencias Python
pip install pyVmomi

# Instalar colecciones de Ansible
ansible-galaxy collection install -r requirements.yml

# O usando el Makefile
make install
```

## ⚙️ Configuración

### 1. Credenciales de VMware ESXi

Editar `inventory/host.ini`:
```ini
[esxi_hosts]
esxi-server ansible_host=168.121.48.254 ansible_user=root ansible_password=cvb123$
```

### 2. Variables del Proyecto

Editar `group_vars/all.yml` para personalizar:
- Credenciales de VMware
- Políticas de seguridad
- Usuarios autorizados
- Reglas de firewall
- Configuración de almacenamiento

### 3. Verificar Conectividad
```bash
make ping
```

## 🚀 Uso del Proyecto

### Despliegue Completo
```bash
# Opción 1: Usando Makefile (recomendado)
make deploy

# Opción 2: Usando ansible-playbook directamente
ansible-playbook -i inventory/host.ini site.yml
```

### Despliegue por Fases
```bash
# Fase 1: Crear VMs en ESXi
make create-vms

# Fase 2: Configurar VMs Linux
make configure-linux

# Fase 3: Configurar VMs Windows
make configure-windows
```

### Despliegue por Nivel de Rúbrica
```bash
# Solo tareas de Nivel 1
make nivel1

# Solo tareas de Nivel 2
make nivel2

# Solo tareas de Nivel 3
make nivel3

# Solo tareas de Nivel 4
make nivel4
```

### Despliegue por Componente
```bash
# Solo seguridad
make security

# Solo procesos y servicios
make processes

# Solo automatización
make automation

# Solo almacenamiento
make storage
```

### Comandos Útiles
```bash
# Ver ayuda con todos los comandos
make help

# Verificar sintaxis de playbooks
make check

# Ejecutar en modo dry-run (sin cambios)
make test

# Verificar conectividad
make ping

# Obtener información de hosts
make facts

# Validar cumplimiento de rúbrica
make validate

# Ver información del proyecto
make info

# Limpiar archivos temporales
make clean
```

## 📊 Componentes Principales

### 1. Seguridad Base (`base_security`)
- **Nivel 2**: Gestión de usuarios con validación
- **Nivel 3**: Instalación de herramientas (UFW, Fail2ban, Auditd)
- **Nivel 4**: Políticas de seguridad claras y restrictivas

**Características:**
- Hardening del sistema
- Configuración de firewall
- Políticas de contraseñas
- Auditoría del sistema
- Actualizaciones automáticas

### 2. Procesos y Servicios (`processes_services`)
- **Nivel 1**: Gestión adecuada de servicios
- **Nivel 3**: Administración con herramientas de monitoreo
- **Nivel 4**: Optimización de procesos

**Características:**
- Verificación de servicios críticos
- Límites de recursos
- Optimización del kernel
- Monitoreo de sistema

### 3. Automatización (`task_automation`)
- **Nivel 2**: Herramientas básicas
- **Nivel 3**: Programaciones funcionales
- **Nivel 4**: Automatización robusta y validada

**Características:**
- Backups automatizados con validación
- Limpieza automatizada del sistema
- Monitoreo proactivo de recursos
- Tareas programadas con cron

### 4. Almacenamiento (`storage_filesystems`)
- **Nivel 3**: Organización clara y funcional
- **Nivel 4**: Uso eficiente de espacio

**Características:**
- Estructura de directorios organizada
- Limpieza automatizada por antigüedad
- Análisis de uso de disco
- Optimización de I/O

### 5. Creación de VMs (`vmware_create`)
- Creación automatizada de VMs Ubuntu y Windows
- Configuración de hardware (CPU, RAM, Disco)
- Configuración de red
- Snapshots iniciales

## 🔧 Personalización

### Agregar Nuevos Usuarios

Editar `group_vars/all.yml`:
```yaml
authorized_users:
  - name: nuevo_usuario
    groups: ["sudo"]
    state: present
```

### Modificar Reglas de Firewall
```yaml
firewall_rules:
  - { port: 8080, proto: tcp, rule: allow, comment: "Aplicación Web" }
```

### Cambiar Configuración de Backups

En `task_automation/tasks/main.yml` puedes modificar:
- Directorio de respaldo
- Frecuencia de backups
- Retención de archivos
- Directorios a respaldar

## 📝 Logs y Monitoreo

### Ubicación de Logs

- **Ansible**: `ansible.log`
- **Backups**: `/var/log/backup.log`
- **Limpieza**: `/var/log/cleanup.log`
- **Monitoreo**: `/var/log/resource_monitor.log`
- **Almacenamiento**: `/var/log/storage_cleanup.log`

### Ver Logs en Tiempo Real
```bash
# Log de Ansible
tail -f ansible.log

# Log de backups
ssh usuario@vm "tail -f /var/log/backup.log"

# Log de monitoreo
ssh usuario@vm "tail -f /var/log/resource_monitor.log"
```

## 🛠️ Troubleshooting

### Error de Conexión a ESXi
```bash
# Verificar conectividad
ping 192.168.1.100

# Verificar credenciales
ansible esxi_hosts -i inventory/host.ini -m ping
```

### Error en Módulos de VMware
```bash
# Reinstalar pyVmomi
pip install --upgrade pyVmomi

# Verificar instalación
python -c "import pyVim; print('OK')"
```

### Error en WinRM (Windows)
```bash
# Verificar estado de WinRM en Windows
Test-WSMan -ComputerName IP_WINDOWS

# Configurar WinRM básico
winrm quickconfig
```

### Modo Debug
```bash
# Ejecutar con verbosidad alta
ansible-playbook -i inventory/host.ini site.yml -vvv
```

## 📚 Documentación Adicional

- [Documentación de Ansible](https://docs.ansible.com/)
- [Módulos de VMware](https://docs.ansible.com/ansible/latest/collections/community/vmware/)
- [Módulos de Windows](https://docs.ansible.com/ansible/latest/collections/ansible/windows/)

## 🎓 Criterios de Evaluación Cumplidos

| Criterio | Nivel 1 | Nivel 2 | Nivel 3 | Nivel 4 |
|----------|---------|---------|---------|---------|
| **Gestión de procesos y servicios** | ✅ | ✅ | ✅ | ✅ |
| **Gestión de seguridad por usuario** | ✅ | ✅ | ✅ | ✅ |
| **Automatización de tareas** | ✅ | ✅ | ✅ | ✅ |
| **Administración de almacenamiento** | ✅ | ✅ | ✅ | ✅ |

## 📄 Licencia

Este proyecto es de código abierto y está disponible para fines educativos.

---

**Última actualización**: Noviembre 2024
**Versión**: 1.0.0