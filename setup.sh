#!/bin/bash
# ============================================================================
# TradeStation MCP — Script de Instalación y Configuración
# ============================================================================
# Este script:
#   1. Verifica los requisitos del sistema
#   2. Instala Python 3.12 si es necesario (via Homebrew)
#   3. Instala el servidor MCP de TradeStation
#   4. Despliega las configuraciones a los clientes de IA
#   5. Verifica que las credenciales estén configuradas
# ============================================================================

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
CONFIG_DIR="$SCRIPT_DIR/config"
ENV_FILE="$SCRIPT_DIR/.env"
ENV_EXAMPLE="$SCRIPT_DIR/.env.example"

# Colores para la salida
ROJO='\033[0;31m'
VERDE='\033[0;32m'
AMARILLO='\033[1;33m'
CYAN='\033[0;36m'
SIN_COLOR='\033[0m'

info()    { echo -e "${CYAN}[INFO]${SIN_COLOR} $1"; }
exito()   { echo -e "${VERDE}[OK]${SIN_COLOR} $1"; }
alerta()  { echo -e "${AMARILLO}[ALERTA]${SIN_COLOR} $1"; }
error()   { echo -e "${ROJO}[ERROR]${SIN_COLOR} $1"; }

echo ""
echo "============================================"
echo "  TradeStation MCP — Instalación"
echo "============================================"
echo ""

# -------------------------------------------------------
# Paso 1: Verificar Python 3.10+
# -------------------------------------------------------
info "Verificando Python..."

PYTHON_CMD=""
for cmd in python3.12 python3.11 python3.10 python3; do
    if command -v "$cmd" &>/dev/null; then
        VERSION=$($cmd --version 2>&1 | grep -oE '[0-9]+\.[0-9]+' | head -1)
        MAJOR=$(echo "$VERSION" | cut -d. -f1)
        MINOR=$(echo "$VERSION" | cut -d. -f2)
        if [ "$MAJOR" -ge 3 ] && [ "$MINOR" -ge 10 ]; then
            PYTHON_CMD="$cmd"
            break
        fi
    fi
done

if [ -z "$PYTHON_CMD" ]; then
    alerta "Python 3.10+ no encontrado en el sistema."
    echo ""
    echo "  Para instalar Python 3.12 via Homebrew, ejecuta:"
    echo ""
    echo "    sudo chown -R \$(whoami) /opt/homebrew"
    echo "    brew install python@3.12"
    echo ""
    echo "  Luego vuelve a ejecutar este script."
    exit 1
fi

exito "Python encontrado: $($PYTHON_CMD --version 2>&1)"

# -------------------------------------------------------
# Paso 2: Verificar/instalar tradestation-mcp
# -------------------------------------------------------
info "Verificando servidor MCP de TradeStation..."

if command -v tradestation-mcp &>/dev/null; then
    exito "tradestation-mcp ya está instalado."
else
    info "Instalando tradestation-mcp via pip..."
    $PYTHON_CMD -m pip install --user tradestation-mcp
    if command -v tradestation-mcp &>/dev/null; then
        exito "tradestation-mcp instalado correctamente."
    else
        alerta "tradestation-mcp instalado pero no en PATH."
        echo "  Puede que necesites agregar ~/.local/bin a tu PATH:"
        echo "  export PATH=\"\$HOME/.local/bin:\$PATH\""
    fi
fi

# -------------------------------------------------------
# Paso 3: Verificar credenciales
# -------------------------------------------------------
info "Verificando credenciales..."

if [ ! -f "$ENV_FILE" ]; then
    alerta "Archivo .env no encontrado."
    echo "  Copiando plantilla..."
    cp "$ENV_EXAMPLE" "$ENV_FILE"
    echo ""
    echo "  Edita el archivo .env con tus credenciales:"
    echo "    nano $ENV_FILE"
    echo ""
    CREDENCIALES_OK=false
else
    source "$ENV_FILE"
    if [ "$TS_CLIENT_ID" = "REEMPLAZAR_CON_TU_CLIENT_ID" ] || [ -z "$TS_CLIENT_ID" ]; then
        alerta "Las credenciales en .env aún son valores de ejemplo."
        echo "  Edita el archivo .env con tus credenciales reales."
        CREDENCIALES_OK=false
    else
        exito "Credenciales configuradas en .env"
        CREDENCIALES_OK=true
    fi
fi

# -------------------------------------------------------
# Paso 4: Desplegar configuraciones a clientes
# -------------------------------------------------------
info "Desplegando configuraciones a clientes de IA..."

# Claude Desktop
CLAUDE_CONFIG_DIR="$HOME/Library/Application Support/Claude"
CLAUDE_CONFIG="$CLAUDE_CONFIG_DIR/claude_desktop_config.json"
if [ -d "$CLAUDE_CONFIG_DIR" ]; then
    if [ ! -f "$CLAUDE_CONFIG" ]; then
        cp "$CONFIG_DIR/claude_desktop.json" "$CLAUDE_CONFIG"
        exito "Configuración de Claude Desktop desplegada."
    else
        alerta "Claude Desktop ya tiene configuración. Revisa manualmente:"
        echo "    $CLAUDE_CONFIG"
    fi
else
    alerta "Claude Desktop no detectado. Configuración guardada en config/claude_desktop.json"
fi

# GitHub Copilot CLI
COPILOT_CONFIG_DIR="$HOME/.copilot"
COPILOT_CONFIG="$COPILOT_CONFIG_DIR/mcp-config.json"
if [ ! -f "$COPILOT_CONFIG" ]; then
    mkdir -p "$COPILOT_CONFIG_DIR"
    cp "$CONFIG_DIR/copilot_cli.json" "$COPILOT_CONFIG"
    exito "Configuración de GitHub Copilot CLI desplegada."
else
    alerta "Copilot CLI ya tiene configuración. Revisa manualmente:"
    echo "    $COPILOT_CONFIG"
fi

# VS Code
VSCODE_DIR="$SCRIPT_DIR/.vscode"
VSCODE_CONFIG="$VSCODE_DIR/mcp.json"
mkdir -p "$VSCODE_DIR"
cp "$CONFIG_DIR/vscode_mcp.json" "$VSCODE_CONFIG"
exito "Configuración de VS Code MCP desplegada en .vscode/mcp.json"

# -------------------------------------------------------
# Paso 5: Actualizar credenciales en configs si están disponibles
# -------------------------------------------------------
if [ "$CREDENCIALES_OK" = true ]; then
    info "Actualizando credenciales en archivos de configuración..."

    # Actualizar VS Code
    sed -i '' "s/REEMPLAZAR_CON_TU_CLIENT_ID/$TS_CLIENT_ID/g" "$VSCODE_CONFIG"
    sed -i '' "s/REEMPLAZAR_CON_TU_CLIENT_SECRET/$TS_CLIENT_SECRET/g" "$VSCODE_CONFIG"

    # Actualizar Claude Desktop si se desplegó
    if [ -f "$CLAUDE_CONFIG" ]; then
        sed -i '' "s/REEMPLAZAR_CON_TU_CLIENT_ID/$TS_CLIENT_ID/g" "$CLAUDE_CONFIG"
        sed -i '' "s/REEMPLAZAR_CON_TU_CLIENT_SECRET/$TS_CLIENT_SECRET/g" "$CLAUDE_CONFIG"
    fi

    # Actualizar Copilot CLI
    if [ -f "$COPILOT_CONFIG" ]; then
        sed -i '' "s/REEMPLAZAR_CON_TU_CLIENT_ID/$TS_CLIENT_ID/g" "$COPILOT_CONFIG"
        sed -i '' "s/REEMPLAZAR_CON_TU_CLIENT_SECRET/$TS_CLIENT_SECRET/g" "$COPILOT_CONFIG"
    fi

    exito "Credenciales actualizadas en todos los clientes."
fi

# -------------------------------------------------------
# Resumen
# -------------------------------------------------------
echo ""
echo "============================================"
echo "  Resumen de Instalación"
echo "============================================"
echo ""
echo "  Python:           $($PYTHON_CMD --version 2>&1)"
command -v tradestation-mcp &>/dev/null && echo "  Servidor MCP:     Instalado" || echo "  Servidor MCP:     Pendiente"
[ "$CREDENCIALES_OK" = true ] && echo "  Credenciales:     Configuradas" || echo "  Credenciales:     Pendientes"
echo "  Puerto OAuth:     3001"
echo ""

if [ "$CREDENCIALES_OK" = true ]; then
    echo "  Todo listo. Para iniciar la primera autenticación:"
    echo ""
    echo "    tradestation-mcp"
    echo ""
    echo "  Esto abrirá tu navegador para iniciar sesión en TradeStation."
    echo ""
    echo "  RECORDATORIO DE SEGURIDAD:"
    echo "  Para usar con Copilot CLI sin ejecución de órdenes:"
    echo ""
    echo "    copilot --allow-tool 'tradestation' \\"
    echo "            --deny-tool 'tradestation(place_order)' \\"
    echo "            --deny-tool 'tradestation(place_group_order)'"
else
    echo "  Pasos pendientes:"
    echo "    1. Obtener credenciales API de TradeStation"
    echo "    2. Editar .env con tus credenciales"
    echo "    3. Ejecutar este script nuevamente: bash setup.sh"
fi
echo ""
