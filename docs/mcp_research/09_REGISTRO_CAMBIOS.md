# Servidor MCP de TradeStation — Registro de Cambios

> Fuente original: https://github.com/theelderwand/tradestation-mcp/blob/main/CHANGELOG.md

---

## [1.0.0] - 06-02-2026

### Agregado

- **36 Herramientas MCP** en tres categorías:
  - **Datos de Mercado** (17 herramientas): instantáneas de cotizaciones, barras históricas, barras/cotizaciones/ticks en transmisión, cadenas de opciones, expiraciones/ejercicios/spreads/riesgo-recompensa de opciones, profundidad de mercado (N2), búsqueda y autocompletado de símbolos, listado de símbolos cripto
  - **Corretaje** (11 herramientas): cuentas, saldos (actuales e inicio del día), posiciones, órdenes (del día e históricas), transmisión de órdenes/posiciones
  - **Ejecución de Órdenes** (8 herramientas): confirmar/colocar/reemplazar/cancelar órdenes, órdenes grupales (OCO y Bracket), disparadores de activación, destinos de enrutamiento
- **5 Indicaciones MCP** para flujos de trabajo comunes: `check_portfolio` (revisar portafolio), `get_stock_price` (obtener precio de acción), `place_trade` (colocar operación), `analyze_options` (analizar opciones), `daily_summary` (resumen diario)
- **Autenticación OAuth2** con inicio de sesión automático basado en navegador y actualización de tokens
- **Persistencia de Tokens** en `~/.tradestation_mcp_tokens.json` con actualización automática (los tokens expiran cada 20 minutos)
- **Resolución Inteligente de Cuentas** — las herramientas de corretaje detectan automáticamente las cuentas cuando se omiten los IDs
- **Soporte de Transmisión** via ventanas de recolección con límite de tiempo para datos de mercado en tiempo real y actualizaciones de órdenes
- **Descripciones Enriquecidas de Herramientas** con etiquetas de dominio para enrutamiento preciso del LLM
- Soporte de configuración para VS Code, Claude Desktop y GitHub Copilot CLI

[1.0.0]: https://github.com/theelderwand/tradestation-mcp/releases/tag/v1.0.0
