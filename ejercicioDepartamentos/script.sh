#!/bin/bash

mkdir techsolutions
cd techsolutions/
mkdir desarrollo disenio administracion compartido
touch normas.txt
touch administracion/informe.txt desarrollo/informe.txt disenio/informe.txt

groupadd disenio
groupadd administracion
groupadd desarrollo

useradd -m -g desarrollo ana
usermod -s /bin/bash ana
useradd -m -s /bin/bash -g desarrollo carlos

chown ana:desarrollo desarrollo/