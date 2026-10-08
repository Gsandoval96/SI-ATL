#!/bin/bash

# Creacion del arbol de directorios
cd ~
mkdir ejercicio

cd ejercicio
mkdir img atlantida
touch README.md

cd img
touch perrete.jpg pez.png cat.gif

cd ../atlantida
mkdir asignaturas scripts
touch nombre.txt

cd asignaturas
mkdir SI PROG EED IPE SOS DIG LM BBDD

cd ../scripts
touch hola.sh nombre.sh

# Añadir contenido a los archivos mediante echo
echo '#!/bin/bash' >> hola.sh
echo "echo 'Hola mundo'" >> hola.sh

echo '#!/bin/bash' >> nombre.sh
echo "echo 'Hola'" >> nombre.sh
echo 'cat ~/ejercicio/atlantida/nombre.txt' >> nombre.sh

echo 'Guillermo Sandoval Schmidt' >> ../nombre.txt

# Instalación y ejecucion de tree
apt install tree
tree ~/ejercicio

# Permisos y ejecución de los scripts
chmod +x hola.sh nombre.sh
./hola.sh
./nombre.sh
