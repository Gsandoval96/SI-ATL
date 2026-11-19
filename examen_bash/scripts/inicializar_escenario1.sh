#!/bin/bash

# Preparar los datos de prueba del escenario 1
mkdir -p "$HOME/datos_busqueda/archivos"

cat > "$HOME/datos_busqueda/bash.txt" << 'EOF'
Bash permite automatizar tareas.
Los scripts facilitan la administracion de sistemas.
BASH es un interprete de comandos.
EOF

cat > "$HOME/datos_busqueda/linux.txt" << 'EOF'
Linux es un sistema operativo.
Permite gestionar usuarios y archivos.
Se utiliza habitualmente en servidores.
EOF

cat > "$HOME/datos_busqueda/scripts.txt" << 'EOF'
Los scripts permiten automatizar tareas.
Un script Bash puede utilizar variables y bucles.
EOF

cat > "$HOME/datos_busqueda/archivos/errores.txt" << 'EOF'
Error de conexion.
Servicio iniciado correctamente.
ERROR de permisos.
EOF

touch "$HOME/datos_busqueda/vacio.txt"

echo "Escenario 1 preparado correctamente."
echo "Directorio de datos: $HOME/datos_busqueda"
