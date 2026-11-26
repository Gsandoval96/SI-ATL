#!/bin/bash

# Crea la estructura de directorios y ficheros
mkdir techsolutions
cd techsolutions/
mkdir desarrollo disenio administracion compartido
touch normas.txt
touch administracion/informe.txt desarrollo/informe.txt disenio/informe.txt

# Crea los grupos correspondientes
groupadd disenio
groupadd administracion
groupadd desarrollo

# Crea los usuarios y los añade su grupo
# Configura el interprete de comandos como /bin/bash
# Crea el directorio /home de cada usuario
useradd -m -s /bin/bash -g desarrollo carlos
useradd -m -s /bin/bash -g desarrollo ana
useradd -m -s /bin/bash -g disenio lucia
useradd -m -s /bin/bash -g disenio pablo
useradd -m -s /bin/bash -g administracion marta

# Configurar la propiedad de los directorios y ficheros
chown -R ana:desarrollo desarrollo/
chown -R lucia:disenio disenio/
chown -R marta:administracion administracion/

# Configurar los permisos
chmod 754 .
chmod 760 desarrollo disenio administracion
chmod 744 compartido
chmod 644 normas.txt
chmod 640 desarrollo/informe.txt disenio/informe.txt administracion/informe.txt