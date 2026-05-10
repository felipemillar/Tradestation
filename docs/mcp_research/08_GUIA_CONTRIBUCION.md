# Servidor MCP de TradeStation — Guía de Contribución

> Fuente original: https://github.com/theelderwand/tradestation-mcp/blob/main/CONTRIBUTING.md

---

## Configuración de Desarrollo

1. Clonar: `git clone https://github.com/theelderwand/tradestation-mcp.git`
2. Entorno virtual: `python -m venv .venv && source .venv/bin/activate`
3. Instalar desarrollo: `pip install -e ".[dev]"`
4. Credenciales: `cp .env.example .env`

## Estructura del Proyecto

```
tradestation-mcp/
├── src/tradestation_mcp/
│   ├── __init__.py          # Versión del paquete
│   ├── server.py            # Punto de entrada del servidor FastMCP e indicaciones
│   ├── auth.py              # Gestor de tokens OAuth2
│   ├── client.py            # Envoltorio del cliente HTTP
│   └── tools/
│       ├── market_data.py   # 17 herramientas de datos de mercado
│       ├── brokerage.py     # 11 herramientas de corretaje
│       └── order_execution.py  # 8 herramientas de ejecución de órdenes
├── tests/
├── pyproject.toml
└── README.md
```

## Estilo de Código — Ruff

```bash
ruff check src/        # Verificar
ruff check src/ --fix  # Auto-corregir
ruff format src/       # Formatear
```

## Agregar una Nueva Herramienta

Usa el decorador `@mcp.tool()`. Prefija la cadena de documentación con la categoría: `MARKET DATA:`, `BROKERAGE:`, u `ORDER EXECUTION:`. Devuelve cadenas JSON.

## Pruebas y Envío

```bash
pytest
```

Bifurcar → Crear rama → Hacer cambios → `ruff check` → `pytest` → Confirmar → Enviar → Solicitud de extracción contra `main`.
