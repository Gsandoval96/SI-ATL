#!/bin/bash

mayoria=18
jubilado=65

echo "Por favor, introduzca su edad:"
read edad

if [ $edad >= 65 ]; then
    echo "Esta usted jubilado"
elif [ $edad >= 18 ]; then
    echo "Es usted mayor de edad"
fi