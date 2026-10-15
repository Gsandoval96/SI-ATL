#!/bin/bash

mayoria=18
jubilado=65

echo "Por favor, introduzca su edad:"
read edad

if [ $edad -ge $jubilado ]; then
    echo "Esta usted jubilado"
elif [ $edad -ge $mayoria ]; then
    echo "Es usted mayor de edad"
else
    echo "Es usted menor de edad"