# Investigación Completa: TradeStation MCP

> Investigación realizada el 9 de Mayo 2026. Cubre tanto la integración **oficial** de TradeStation como las implementaciones **de código abierto** de la comunidad.

---

## 1. ¿Qué es el TradeStation MCP?

El **MCP (Protocolo de Contexto de Modelo)** de TradeStation es un puente estandarizado que conecta cuentas de corretaje de TradeStation con asistentes de IA como Claude, GitHub Copilot y otros clientes MCP. Permite que un modelo de lenguaje (LLM) acceda a datos de mercado en tiempo real, gestione cuentas y ejecute operaciones de trading de forma conversacional.

### Arquitectura
```
Trader → Asistente IA (Claude/Copilot) → Servidor MCP (TradeStation) → API de TradeStation → Mercados (Acciones, Opciones, Futuros) + Cuenta de Corretaje
```

---

## 2. Dos Caminos de Integración

| Aspecto | Oficial (TradeStation HUB) | Código Abierto (GitHub) |
|---|---|---|
| **Proveedor** | TradeStation Securities | Comunidad de desarrolladores |
| **Configuración** | Plug-and-play desde TradeStation HUB | Instalación local + claves API propias |
| **Requisito de cuenta** | Saldo mínimo **USD $10,000** | Cualquier cuenta con acceso API |
| **Plataforma IA** | Claude Pro (suscripción requerida) | Cualquier cliente MCP |
| **Costo adicional** | Suscripción Claude Pro | Gratis (código abierto) |
| **Seguridad** | Gestionada por TradeStation | Responsabilidad del usuario |
| **Flexibilidad** | Limitada al conector oficial | Total — código fuente disponible |

---

## 3. Integración Oficial de TradeStation

### Requisitos
- Cuenta de corretaje TradeStation activa
- Saldo mínimo: **USD $10,000**
- Suscripción activa a **Claude Pro**

### Pasos de Configuración
1. Iniciar sesión en TradeStation.com
2. Ir al **TradeStation HUB** → sección "Plataforma"
3. Localizar y habilitar la opción **MCP**
4. En Claude Desktop, hacer clic en **"+"** → **Agregar Conectores** → **Gestionar Conectores**
5. Buscar el conector oficial "TradeStation" y seguir las indicaciones de autenticación

---

## 4. Implementaciones de Código Abierto

### 4.1 `theelderwand/tradestation-mcp` (Python) — Recomendado

| Propiedad | Detalle |
|---|---|
| **Lenguaje** | Python 3.10+ |
| **Instalación** | `pip install tradestation-mcp` |
| **Ejecución rápida** | `uvx tradestation-mcp` |
| **Herramientas** | **36 herramientas MCP** |
| **Indicaciones** | 5 indicaciones preconfiguradas |
| **Licencia** | MIT |
| **Versión** | v1.0.0 (7 de febrero de 2026) |
| **GitHub** | https://github.com/theelderwand/tradestation-mcp |

### 4.2 `maven81g/tradestation_mcp` (Node.js)

| Propiedad | Detalle |
|---|---|
| **Lenguaje** | TypeScript/JavaScript (Node.js 18+) |
| **Instalación** | `git clone` + `npm install` + `npm run build` |
| **Herramientas** | ~12 herramientas |
| **Licencia** | ISC |
| **GitHub** | https://github.com/maven81g/tradestation_mcp |

---

## 5. Catálogo Completo de Herramientas (Servidor Python — 36 herramientas)

### Datos de Mercado (17 herramientas)

| Herramienta | Descripción |
|---|---|
| `get_quote_snapshots` | Cotizaciones en tiempo real para múltiples símbolos |
| `get_bars` | Barras/velas históricas de precios |
| `stream_bars` | Transmisión de barras en tiempo real |
| `stream_tick_bars` | Transmisión de barras por ticks |
| `stream_quotes` | Transmisión de cotizaciones en vivo |
| `stream_market_depth_quotes` | Profundidad de mercado (Nivel 2) — cotizaciones |
| `stream_market_depth_aggregates` | Profundidad de mercado — agregados |
| `get_crypto_symbol_names` | Lista de símbolos cripto disponibles |
| `get_symbol_details` | Información detallada de un símbolo |
| `suggest_symbols` | Sugerencias de autocompletado de símbolos |
| `search_symbols` | Búsqueda avanzada de símbolos |
| `get_option_expirations` | Fechas de expiración de opciones |
| `get_option_strikes` | Precios de ejercicio disponibles |
| `get_option_risk_reward` | Análisis riesgo/recompensa de opciones |
| `get_option_spread_types` | Tipos de spreads de opciones disponibles |
| `stream_option_chain` | Transmisión de cadena de opciones completa |
| `stream_option_quotes` | Transmisión de cotizaciones de opciones |

### Corretaje (11 herramientas)

| Herramienta | Descripción |
|---|---|
| `get_accounts` | Listar todas las cuentas de corretaje |
| `get_balances` | Saldos de cuenta y poder de compra |
| `get_balances_bod` | Saldos al inicio del día |
| `get_positions` | Posiciones actuales con ganancias/pérdidas |
| `get_orders` | Historial de órdenes |
| `get_orders_by_id` | Detalle de una orden específica |
| `get_historical_orders` | Órdenes históricas |
| `get_historical_orders_by_id` | Detalle de una orden histórica |
| `stream_orders` | Transmisión de actualizaciones de órdenes |
| `stream_orders_by_id` | Transmisión de actualizaciones de una orden |
| `stream_positions` | Transmisión de cambios en posiciones |

### Ejecución de Órdenes (8 herramientas)

| Herramienta | Descripción |
|---|---|
| `confirm_order` | Vista previa: costos, márgenes y requisitos (SOLO LECTURA) |
| `place_order` | Ejecutar una orden en el mercado |
| `confirm_group_order` | Vista previa de órdenes grupales (OCO/Bracket) |
| `place_group_order` | Ejecutar órdenes grupales |
| `replace_order` | Modificar una orden existente |
| `cancel_order` | Cancelar una orden activa |
| `get_activation_triggers` | Obtener disparadores de activación disponibles |
| `get_routes` | Obtener rutas de ejecución disponibles |

### Indicaciones Preconfiguradas (5)

| Indicación | Uso |
|---|---|
| Revisión de Portafolio | Revisión completa del portafolio |
| Búsqueda de Acciones | Búsqueda rápida de información de acciones |
| Colocación de Operaciones | Asistencia para colocar operaciones |
| Análisis de Opciones | Análisis de cadenas de opciones |
| Resumen Diario | Resumen diario del mercado/portafolio |

---

## 6. Configuración para Diferentes Clientes

### Claude Desktop
```json
{
  "mcpServers": {
    "tradestation": {
      "command": "tradestation-mcp",
      "env": {
        "TS_CLIENT_ID": "tu_clave_api",
        "TS_CLIENT_SECRET": "tu_secreto_api"
      }
    }
  }
}
```
**Ubicación del archivo:**
- macOS: `~/Library/Application Support/Claude/claude_desktop_config.json`
- Windows: `%APPDATA%\Claude\claude_desktop_config.json`

### VS Code (Copilot / MCP)
```json
{
  "servers": {
    "tradestation": {
      "command": "tradestation-mcp",
      "env": {
        "TS_CLIENT_ID": "tu_clave_api",
        "TS_CLIENT_SECRET": "tu_secreto_api"
      }
    }
  }
}
```
**Ubicación:** `.vscode/mcp.json`

### GitHub Copilot CLI
```json
{
  "mcpServers": {
    "tradestation": {
      "type": "stdio",
      "command": "tradestation-mcp",
      "env": {
        "TS_CLIENT_ID": "tu_clave_api",
        "TS_CLIENT_SECRET": "tu_secreto_api"
      }
    }
  }
}
```
**Ubicación:** `~/.copilot/mcp-config.json`

---

## 7. Seguridad — Consideraciones Críticas

**ADVERTENCIA**: Este servidor se conecta a la **API de producción** de TradeStation. **Todas las órdenes son REALES** y con dinero real.

### Mejores Prácticas

| Práctica | Detalle |
|---|---|
| **Nunca subir credenciales al repositorio** | Usar `.env` y asegurar que esté en `.gitignore` |
| **Usar cuentas de simulación** | Para pruebas, usar siempre operaciones simuladas |
| **Restringir herramientas peligrosas** | Bloquear `place_order` y `place_group_order` en el cliente |
| **Tokens en texto plano** | `~/.tradestation_mcp_tokens.json` guarda tokens sin cifrar |
| **Los tokens de actualización no expiran** | Por defecto no expiran; contactar a TS para habilitar rotación (30 min) |
| **Confirmar antes de ejecutar** | Siempre usar `confirm_order` antes de `place_order` |

### Restringir Herramientas Peligrosas (Copilot CLI)
```bash
copilot --allow-tool 'tradestation' \
        --deny-tool 'tradestation(place_order)' \
        --deny-tool 'tradestation(place_group_order)'
```

---

## 8. Obtener Claves API de TradeStation

1. Ir al Portal de Desarrolladores de TradeStation: https://developer.tradestation.com/
2. Registrar una nueva aplicación
3. Obtener **ID de Cliente** y **Secreto de Cliente**
4. Configurar URLs de Retorno Permitidas: `http://localhost:3000`
5. Agregar credenciales al archivo `.env`

**Nota:** Necesitas una cuenta de corretaje activa. Correo de soporte: ClientExperience@tradestation.com

---

## 9. Solución de Problemas

| Problema | Solución |
|---|---|
| `TS_CLIENT_ID environment variable is required` | Verificar que `.env` existe y tiene las credenciales |
| El navegador no se abre para autenticar | Visitar manualmente la URL impresa en la consola de errores |
| `Token refresh failed` | Eliminar `~/.tradestation_mcp_tokens.json` y reiniciar |
| `No brokerage accounts found` | Verificar que la clave API tenga las sesiones correctas |
| Claude Desktop no conecta | Reiniciar completamente Claude Desktop después de editar la configuración |

---

## 10. Comparativa: Python vs Node.js vs Oficial

| Característica | Python (theelderwand) | Node.js (maven81g) | Oficial |
|---|---|---|---|
| **Herramientas totales** | 36 | ~12 | ~20-25 (estimado) |
| **Transmisión en vivo** | Sí | No | Sí |
| **OAuth automático** | Apertura automática del navegador | Token de actualización manual | Integrado |
| **Opciones avanzadas** | Riesgo/recompensa, spreads | Básico | Sí |
| **Docker** | Dockerfile incluido | No | N/A |
| **Saldo mínimo** | No requerido | No requerido | USD $10,000 |
| **Madurez** | Alta (Versión v1.0.0) | Baja (1 commit) | Muy alta (Oficial) |

---

## 11. Enlaces de Referencia

| Recurso | URL |
|---|---|
| Documentación API de TradeStation | https://api.tradestation.com/docs/specification/ |
| Portal de Desarrolladores TradeStation | https://developer.tradestation.com/ |
| Especificación del Protocolo MCP | https://modelcontextprotocol.io/ |
| GitHub: Servidor MCP en Python | https://github.com/theelderwand/tradestation-mcp |
| GitHub: Servidor MCP en Node.js | https://github.com/maven81g/tradestation_mcp |
| TradeStation HUB (Oficial) | https://www.tradestation.com (sección Plataforma) |
