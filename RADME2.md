Proyecto Ansible - Gestión de Infraestructura Segura (Linux/ESXi)
📋 Descripción
Proyecto de automatización de infraestructura diseñado para desplegar, configurar y asegurar entornos Linux sobre VMware ESXi. El proyecto se centra en la implementación de una estrategia de Hardening (Endurecimiento) de Nivel 4, cumpliendo con estándares estrictos de seguridad, auditoría y optimización de recursos.
________________________________________
🛡️ Arquitectura de Seguridad y Hardening
Este proyecto implementa una estrategia de defensa en profundidad (Defense in Depth), aplicando controles técnicos y administrativos para garantizar la integridad, confidencialidad y disponibilidad del entorno.
🔒 1. Protección de Identidad y Accesos
•	Gestión de Secretos (Encryption at Rest): Credenciales críticas (vCenter, Root) protegidas mediante Ansible Vault (AES-256), eliminando la exposición de contraseñas en texto plano.
•	Autenticación Robusta: Deshabilitación de acceso root vía SSH y aplicación de políticas de contraseñas fuertes (expiración, complejidad y bloqueo tras intentos fallidos).
•	Cultura de Seguridad: Implementación de Banners de Advertencia Legal (MOTD) que notifican sobre el monitoreo activo y las políticas de acceso restringido.
🛡️ 2. Defensa Activa contra Amenazas
•	Antimalware Residente: Despliegue de ClamAV Daemon para el escaneo y monitoreo continuo de amenazas en el sistema de archivos.
•	Prevención de Intrusiones (IPS): Configuración de Fail2ban para monitorear logs de autenticación y bloquear automáticamente IPs sospechosas.
•	Seguridad Perimetral: Configuración de UFW con política por defecto Default Deny (Denegar todo), permitiendo únicamente tráfico legítimo.
📝 3. Auditoría y Control Interno
•	Auditoría de Sistema (Auditd): Reglas personalizadas para monitorear cambios en archivos críticos (/etc/passwd, /etc/shadow) y registrar elevaciones de privilegios.
•	Integridad de Archivos: Permisos estrictos (0600) en archivos de configuración sensibles.
•	Hardening de SSH: Protocolo 2 forzado, X11 forwarding deshabilitado y tiempos de espera configurados.
________________________________________
🏗️ Estructura del Proyecto
Plaintext
ansible-so-linux/
├── .vault_pass                 # Archivo de clave (NO INCLUIDO EN REPO)
├── ansible.cfg                 # Configuración general
├── Makefile                    # Automatización de comandos (con soporte Vault)
├── site.yml                    # Playbook principal (3 Fases)
├── inventory/
│   └── host.ini                # Inventario de hosts
├── group_vars/
│   ├── all.yml                 # Variables de configuración general
│   └── secrets.yml             # [ENCRIPTADO] Credenciales sensibles
└── roles/
    ├── base_security/          # Hardening, ClamAV, Fail2ban, UFW, Vault
    ├── processes_services/     # Gestión de servicios críticos
    ├── task_automation/        # Cron jobs y backups automáticos
    ├── storage_filesystems/    # Gestión de disco y limpieza
    └── vmware_create/          # Despliegue en ESXi
📦 Requisitos Previos
Software Necesario
•	Controlador: Linux (WSL2 o Nativo)
•	Python: 3.8+
•	Ansible: 2.10+
•	VMware ESXi: 6.5+
Instalación de Dependencias
Bash
# Instalar librerías de Python y colecciones de Ansible
make install
🔐 Configuración de Secretos (Ansible Vault)
Este proyecto requiere un archivo de contraseña para desencriptar las credenciales en tiempo de ejecución.
1.	Crear el archivo de contraseña:
Ejecuta esto en tu terminal (en la raíz del proyecto):
Bash
# Crea el archivo con tu contraseña maestra (ej: admin123)
echo "admin123" > ~/.vault_pass
chmod 600 ~/.vault_pass
2.	Verificar el Makefile:
Asegúrate de que la variable VAULT_PASS_FILE en el Makefile apunte a ~/.vault_pass.
3.	Editar credenciales (Opcional):
Si necesitas cambiar la contraseña de ESXi:
Bash
ansible-vault edit group_vars/secrets.yml --vault-password-file ~/.vault_pass
🚀 Uso del Proyecto
El despliegue está totalmente automatizado mediante Makefile.
Comandos Principales
Comando	Descripción
make deploy	Despliegue Completo: Crea las VMs y aplica toda la configuración.
make create-vms	Solo crea las máquinas virtuales en ESXi (Fase 1).
make configure-vms	Aplica configuración y hardening a las VMs Linux (Fase 2).
make security	Ejecuta solo las tareas de seguridad (Firewall, ClamAV, Vault).
make ping	Verifica conexión con los hosts (usando Vault automáticamente).
make validate	Muestra el reporte de cumplimiento de rúbrica.
Ejemplo de Ejecución
Bash
# 1. Verificar conectividad
make ping

# 2. Iniciar despliegue completo
make deploy
📊 Matriz de Cumplimiento (Nivel 4)
Criterio	Implementación Técnica	Nivel Alcanzado
Seguridad Local	Permisos 0600 en shadow, Hardening SSH, Gestión de usuarios.	✅ Nivel 4
Amenazas	ClamAV Daemon (Antivirus), Fail2ban (IPS), UFW.	✅ Nivel 4
Prácticas Seguras	Banner Legal (MOTD), uso de sudo restringido.	✅ Nivel 4
Políticas	Ansible Vault para secretos, Auditd para trazas.	✅ Nivel 4
Almacenamiento	Limpieza automática de logs y backups rotativos.	✅ Nivel 4
📄 Licencia
Este proyecto es de código abierto para fines educativos y de demostración de arquitectura segura.

