#!/bin/bash

echo '------------------COMIENZO TREE-----------------'
        apt install tree
echo '------------------TREE INSTALADO----------------'

echo '------------------COMIENZO MKDIR----------------'
        mkdir pruebas
        mkdir pruebas/dir1 pruebas/dir2 pruebas/dir3 pruebas/directorio
        mkdir -p pruebas/padre/hijo
        mkdir pruebas/scripts
echo '-----------ARBOL DE DIRECTORIOS CREADO-----------'

echo '------------COMIENZO hola_mundo.sh---------------'
        cd pruebas/scripts 
        #Estoy en ~/pruebas/scripts
        touch hola_mundo.sh
        chmod +x hola_mundo.sh
echo '---------CREADO hola_mundo.sh con permisos-----------'

echo '----------COMIENZO ejecutar TREE-------------'
        cd ~
        #Estoy en ~
        tree pruebas
echo '-----------EJECUTADO TREE--------------------------'