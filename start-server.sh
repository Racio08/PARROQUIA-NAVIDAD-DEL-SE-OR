#!/bin/bash

# Script para iniciar el servidor web de la Parroquia

echo "🙏 Iniciando servidor web de la Parroquia Navidad del Señor..."
echo ""

# Verifica si Python está instalado
if command -v python3 &> /dev/null; then
    echo "✅ Python 3 detectado"
    echo "Abriendo http://localhost:8000"
    echo ""
    echo "Presiona Ctrl+C para detener el servidor"
    echo ""
    python3 -m http.server 8000
elif command -v python &> /dev/null; then
    echo "✅ Python detectado"
    echo "Abriendo http://localhost:8000"
    echo ""
    echo "Presiona Ctrl+C para detener el servidor"
    echo ""
    python -m SimpleHTTPServer 8000
elif command -v npx &> /dev/null; then
    echo "✅ Node.js detectado"
    echo "Abriendo http://localhost:8080"
    echo ""
    echo "Presiona Ctrl+C para detener el servidor"
    echo ""
    npx http-server -p 8080 -o
else
    echo "❌ No se encontró Python ni Node.js"
    echo "Por favor instala uno de los siguientes:"
    echo "  - Python (https://www.python.org)"
    echo "  - Node.js (https://nodejs.org)"
    exit 1
fi
