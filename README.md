# TradeStation MCP — Entorno de Trabajo

Proyecto configurado para integrar TradeStation con asistentes de IA via MCP (Protocolo de Contexto de Modelo).

## Estructura del Proyecto

```
Tradestation/
├── docs/mcp_research/         # Documentación técnica completa (español)
├── config/
│   ├── claude_desktop.json    # Configuración para Claude Desktop
│   ├── copilot_cli.json       # Configuración para GitHub Copilot CLI
│   └── vscode_mcp.json        # Configuración para VS Code
├── .env.example               # Plantilla de variables de entorno
├── .env                       # Credenciales (NO versionar)
├── .gitignore                 # Exclusiones de seguridad
├── setup.sh                   # Script de instalación automatizada
└── README.md                  # Este archivo
```

## Inicio Rápido

1. Obtener credenciales API desde TradeStation (ClientExperience@tradestation.com)
2. Copiar `.env.example` a `.env` y completar con tus credenciales
3. Ejecutar el script de instalación: `bash setup.sh`
4. El script instala dependencias y despliega las configuraciones a los clientes

## Seguridad

- Las credenciales se almacenan exclusivamente en `.env` (excluido del repositorio)
- Las herramientas de ejecución de órdenes están bloqueadas por defecto
- Los tokens OAuth se guardan en `~/.tradestation_mcp_tokens.json`
