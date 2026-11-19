#!/bin/bash
contador=0
if [ $# -eq 1 ]; then
   if [ -d $1 ]; then
        for archivo in "$1"/*.txt
        do
            echo "NOMBRE"
            echo $archivo
            echo "NUMERO LINEAS"
            wc -l $archivo
            echo "PRIMERA LINEA"
            head -n 1 $archivo
            echo "ULTIMA LINEA"
            tail -n 1 $archivo
            contador=$((contador+1))
        done
   else
        echo "ERROR: no es un directorio"
   fi
else
    echo "ERROR: numero parametros"
fi

echo "NUMERO DE ARCHIVOS PROCESADOS: $contador"
