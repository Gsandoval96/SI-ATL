#!/bin/bash

# Instalar tree si no esta disponible
if ! command -v tree; then
    apt-get update
    apt-get install -y tree
fi

# Crear los grupos y usuarios iniciales
groupadd soporte
groupadd gestion

useradd -m -g soporte -s /bin/sh lucas
useradd -m -g gestion -s /bin/bash bruno

# Crear los directorios y archivos del servidor
mkdir -p /srv/servicio/operaciones
mkdir -p /srv/servicio/auditoria

cd /srv/servicio

echo "Turno de mantenimiento: manana." > operaciones/turno.txt
echo "Revisar el estado de los equipos." >> operaciones/turno.txt

echo "Revision del servicio pendiente." > auditoria/revision.txt
echo "Comprobar los registros de actividad." >> auditoria/revision.txt

# Configurar los propietarios y grupos iniciales
chown root:root /srv/servicio
chown root:gestion operaciones
chown bruno:gestion operaciones/turno.txt
chown bruno:gestion auditoria
chown bruno:gestion auditoria/revision.txt

# Configurar los permisos iniciales
chmod 755 /srv/servicio
chmod 750 operaciones
chmod 660 operaciones/turno.txt
chmod 770 auditoria
chmod 660 auditoria/revision.txt

# Mostrar la configuracion inicial del servidor
echo "Grupos iniciales:"
getent group soporte gestion

echo "Usuarios iniciales:"
getent passwd lucas bruno
id lucas
id bruno

echo "Entorno del bloque III preparado."
tree /srv/servicio
