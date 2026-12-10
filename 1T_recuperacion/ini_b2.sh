#!/bin/bash

# Instalar tree si no esta disponible
if ! command -v tree; then
    apt-get update
    apt-get install -y tree
fi

# Crear los directorios del bloque II
mkdir -p ~/empresa/registros/enero
mkdir -p ~/empresa/registros/febrero
mkdir -p ~/empresa/documentos
mkdir -p ~/empresa/copias
mkdir -p ~/empresa/temporal

cd ~/empresa

# Crear los archivos y rellenarlos con texto
echo "Inicio del sistema
INFO Conexion establecida
ERROR de red
Servicio recuperado
Fin del registro" > registros/enero/equipo01.txt

echo "Inicio del sistema
INFO Revision del disco
AVISO Espacio disponible bajo
Fin del registro" > registros/enero/equipo02.txt

echo "Inicio del sistema
ERROR de conexion
ERROR de memoria
Reinicio del servicio
INFO Servicio recuperado
Fin del registro" > registros/enero/equipo03.txt

echo "Inicio del sistema
Conexion establecida
ERROR de conexion
Reinicio del servicio
ERROR de memoria
Fin del registro" > registros/febrero/equipo01.txt

echo "Inicio del sistema
Comprobacion del disco
ERROR de almacenamiento
Servicio recuperado
Fin del registro" > registros/febrero/equipo02.txt

echo "Inicio del sistema
Comprobacion de memoria
Funcionamiento correcto
Fin del registro" > registros/febrero/equipo03.txt

echo "MANUAL DE OPERACIONES
Consultar los registros de actividad.
Revisar el estado de los equipos.
Comprobar las conexiones de red.
Registrar las incidencias detectadas.
Verificar el funcionamiento del servicio.
Actualizar la documentacion." > documentos/manual.txt

echo "INSTRUCCIONES DE TRABAJO
Revisar los registros de cada mes.
Mantener una copia de la documentacion." > documentos/instrucciones.txt

echo "Registro temporal de pruebas." > temporal/pruebas.txt
echo "Datos temporales de trabajo." > temporal/datos.tmp

# Mostrar el entorno creado
echo "Entorno del bloque II preparado."
tree ~/empresa
