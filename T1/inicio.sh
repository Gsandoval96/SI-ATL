#!/bin/bash

apt install tree

mkdir pruebas
mkdir pruebas/dir1 pruebas/dir2 pruebas/dir3 pruebas/directorio
mkdir -p pruebas/padre/hijo
mkdir pruebas/scripts

cd pruebas/scripts 

#Estoy en ~/pruebas/scripts
        touch hola_mundo.sh
        chmod +x hola_mundo.sh