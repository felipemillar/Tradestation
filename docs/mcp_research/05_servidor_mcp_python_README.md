# Servidor MCP de TradeStation en Python (theelderwand)

> Fuente original: https://github.com/theelderwand/tradestation-mcp

---

Un servidor [MCP (Protocolo de Contexto de Modelo)](https://modelcontextprotocol.io/) que expone la [API completa de TradeStation](https://api.tradestation.com/docs/specification/) como herramientas para aplicaciones impulsadas por LLM como Claude Desktop, VS Code Copilot y otros clientes MCP.

## Características
- **36 Herramientas MCP** cubriendo las tres categorías de la API de TradeStation:
  - **Datos de Mercado** (17 herramientas): Cotizaciones, barras históricas, cadenas de opciones, profundidad de mercado, búsqueda de símbolos, transmisión en vivo
  - **Corretaje** (11 herramientas): Cuentas, saldos, posiciones, órdenes, historial de órdenes, transmisión en vivo
  - **Ejecución de Órdenes** (8 herramientas): Colocar/confirmar/reemplazar/cancelar órdenes, órdenes grupales (OCO/Bracket), rutas
- **5 Indicaciones MCP** para flujos de trabajo comunes: revisión de portafolio, búsqueda de acciones, colocación de operaciones, análisis de opciones, resumen diario
- **Autenticación OAuth2 Incorporada**: Abre tu navegador para inicio de sesión seguro en TradeStation — sin gestión manual de tokens
- **Actualización Automática de Tokens**: Los tokens de acceso se actualizan automáticamente (expiran cada 20 minutos)
- **Soporte de Transmisión**: Datos de mercado en tiempo real y actualizaciones de órdenes via ventanas de recolección con límite de tiempo
- **Resolución Inteligente de Cuentas**: Las herramientas de corretaje detectan automáticamente tus cuentas cuando no se especifican IDs
- **Descripciones Enriquecidas de Herramientas**: Descripciones etiquetadas por dominio aseguran que el LLM enrute correctamente "¿Cuál es mi saldo?" a herramientas de corretaje y "¿Cuál es el precio de la acción?" a herramientas de datos de mercado

## Requisitos Previos
- **Python 3.10+**
- **Cuenta de TradeStation** con acceso a la API
- **Clave API de TradeStation** — [Obtén una aquí](https://api.tradestation.com/docs/faq#how-do-i-get-an-api-key)

### Desde PyPI (recomendado)
```bash
pip install tradestation-mcp
```

### Desde el código fuente (desarrollo)
```bash
git clone https://github.com/theelderwand/tradestation-mcp.git
cd tradestation-mcp
python -m venv .venv
source .venv/bin/activate   # macOS/Linux
pip install -e ".[dev]"
```

### Ejecución rápida con uvx (sin instalación)
```bash
uvx tradestation-mcp
```

## Configuración
1. Copiar el archivo de entorno de ejemplo:
   ```bash
   cp .env.example .env
   ```

2. Editar `.env` con tus credenciales de la API de TradeStation:
   ```env
   TS_CLIENT_ID=tu_clave_api_aqui
   TS_CLIENT_SECRET=tu_secreto_api_aqui
   TS_REDIRECT_PORT=3000
   ```

3. Asegúrate de que tu clave API tenga `http://localhost:3000` en sus URLs de Retorno Permitidas (esto es predeterminado para claves nuevas).

## Primera Ejecución — Autenticación
En el primer inicio, el servidor:
1. Abre tu navegador predeterminado en la página de inicio de sesión de TradeStation
2. Inicias sesión con tus credenciales de TradeStation y autorizas la aplicación
3. El navegador redirige de vuelta a `localhost:3000` donde el servidor captura el código de autorización
4. Los tokens se intercambian y se guardan en `~/.tradestation_mcp_tokens.json`

Los inicios posteriores usarán el token de actualización guardado — no se necesita navegador a menos que el token sea revocado.

## Uso con GitHub Copilot CLI

GitHub Copilot CLI almacena las configuraciones de servidores MCP en `~/.copilot/mcp-config.json`.

### Opción A: Interactiva (dentro de Copilot CLI)
1. Lanza `copilot` en tu terminal
2. Escribe `/mcp add`
3. Completa los campos: Nombre: `tradestation`, Tipo: `stdio`, Comando: `tradestation-mcp`
4. Presiona `Ctrl+S` para guardar

### Opción B: Editar el archivo de configuración directamente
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

> **Nota**: Si instalaste desde el código fuente en vez de pip, reemplaza `"command": "tradestation-mcp"` con la ruta completa a tu ejecutable de Python y usa `"args": ["-m", "tradestation_mcp.server"]`.

### Permitir herramientas sin aprobación manual (opcional)
```bash
copilot --allow-tool 'tradestation'
```

O denegar herramientas peligrosas específicas mientras permites el resto:
```bash
copilot --allow-tool 'tradestation' --deny-tool 'tradestation(place_order)' --deny-tool 'tradestation(place_group_order)'
```

## Uso con Claude Desktop
Agregar a tu configuración de Claude Desktop (`%APPDATA%\Claude\claude_desktop_config.json` en Windows):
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

## Uso con VS Code (Copilot / MCP)
Agregar a tu archivo `.vscode/mcp.json` de VS Code:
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

## Herramientas de Datos de Mercado
| Herramienta | Descripción | Consulta de Ejemplo |
|------|-------------|---------------|
| `get_quote_snapshots` | Cotizaciones de precio actuales | "¿Cuál es el precio de MSFT?" |
| `get_bars` | Barras OHLCV históricas | "Muéstrame el gráfico diario de AAPL del último mes" |
| `stream_bars` | Barras en transmisión en vivo | "Transmite barras de 1 minuto en vivo para TSLA" |
| `get_crypto_symbol_names` | Listar pares cripto | "¿Qué símbolos cripto están disponibles?" |
| `get_symbol_details` | Info/metadatos del símbolo | "¿En qué bolsa cotiza MSFT?" |
| `get_option_expirations` | Fechas de expiración de opciones | "¿Cuándo expiran las opciones de AAPL?" |
| `get_option_risk_reward` | Análisis riesgo/recompensa | "¿Cuál es la ganancia máxima de este spread?" |
| `get_option_spread_types` | Estrategias disponibles | "¿Qué tipos de spreads de opciones existen?" |
| `get_option_strikes` | Precios de ejercicio disponibles | "Muestra los strikes de opciones de AAPL" |
| `stream_option_chain` | Cadena de opciones en vivo | "Muéstrame la cadena de opciones de AAPL" |
| `stream_option_quotes` | Cotización de opciones en vivo | "Transmite las griegas de estos contratos" |
| `stream_quotes` | Transmisión de cotizaciones en vivo | "Transmite precios en vivo de MSFT,AAPL" |
| `stream_market_depth_quotes` | Datos Nivel 2 | "Muestra la profundidad de mercado de MSFT" |
| `stream_market_depth_aggregates` | Profundidad agregada | "Muestra el libro de órdenes agregado de SPY" |
| `suggest_symbols` | Autocompletado de símbolos | "Busca símbolos de Tesla" |
| `search_symbols` | Búsqueda avanzada de símbolos | "Busca futuros de ES" |
| `stream_tick_bars` | Barras basadas en ticks | "Muestra barras por ticks de MSFT" |

## Herramientas de Corretaje
| Herramienta | Descripción | Consulta de Ejemplo |
|------|-------------|---------------|
| `get_accounts` | Listar cuentas | "¿Qué cuentas tengo?" |
| `get_balances` | Saldos actuales | "¿Cuál es mi saldo de cuenta?" |
| `get_balances_bod` | Saldos de apertura | "¿Cuál era mi saldo al abrir el mercado?" |
| `get_positions` | Posiciones actuales | "¿Qué acciones tengo?" |
| `get_orders` | Órdenes del día | "¿Tengo órdenes abiertas?" |
| `get_orders_by_id` | Búsqueda de orden específica | "Muéstrame la orden 123456789" |
| `get_historical_orders` | Historial de órdenes pasadas | "Muestra mis operaciones de la semana pasada" |
| `get_historical_orders_by_id` | Orden pasada específica | "Busca la orden histórica 123456789" |
| `stream_orders` | Actualizaciones de órdenes en vivo | "Transmite las actualizaciones de estado de mis órdenes" |
| `stream_orders_by_id` | Orden específica en vivo | "Vigila la orden 123456789 por ejecuciones" |
| `stream_positions` | Actualizaciones de posiciones en vivo | "Transmite las ganancias/pérdidas de mi portafolio" |

## Herramientas de Ejecución de Órdenes
| Herramienta | Descripción | Consulta de Ejemplo |
|------|-------------|---------------|
| `confirm_order` | Vista previa del costo de la orden | "¿Cuánto cuesta comprar 100 MSFT?" |
| `place_order` | Ejecutar una operación | "Compra 100 acciones de MSFT" |
| `confirm_group_order` | Vista previa de orden grupal | "Vista previa de mi orden bracket" |
| `place_group_order` | Colocar OCO/bracket | "Coloca una orden bracket en AAPL" |
| `replace_order` | Modificar orden abierta | "Cambia mi límite a $150" |
| `cancel_order` | Cancelar orden abierta | "Cancela la orden 123456789" |
| `get_activation_triggers` | Disparadores condicionales | "¿Qué tipos de disparadores están disponibles?" |
| `get_routes` | Rutas de órdenes | "¿Qué rutas puedo usar?" |

## Notas de Seguridad
- **Almacenamiento de Tokens**: Los tokens se guardan en texto plano en `~/.tradestation_mcp_tokens.json`. Este archivo contiene tu token de actualización que se puede usar para obtener nuevos tokens de acceso. Asegura que tu directorio personal tenga permisos apropiados.
- **Tokens de Actualización**: Por defecto, los tokens de actualización de TradeStation no expiran. Puedes contactar a Experiencia del Cliente de TradeStation para habilitar rotación (expiración de 30 minutos).
- **Seguridad de Órdenes**: La descripción de la herramienta `place_order` instruye al LLM a siempre llamar `confirm_order` primero, pero esto es orientación — la herramienta en sí no lo impone.
- **API de Producción**: Este servidor se conecta a la API de producción de TradeStation. Todas las órdenes son REALES.

## Solución de Problemas
**"TS_CLIENT_ID environment variable is required"**
- Asegúrate de que tu archivo `.env` existe o establece las variables de entorno directamente.

**El navegador no se abre para autenticación**
- Visita manualmente la URL impresa en los registros de la consola de errores.
- Asegúrate de que el puerto 3000 (o tu puerto configurado) no esté en uso.

**"Token refresh failed"**
- Elimina `~/.tradestation_mcp_tokens.json` y reinicia para re-autenticarte.

**"No brokerage accounts found"**
- Asegúrate de que tu clave API tenga las sesiones correctas configuradas. Contacta a Experiencia del Cliente de TradeStation.

## Licencia
[MIT](LICENSE)

## Enlaces
- [Registro de Cambios](CHANGELOG.md)
- [Política de Seguridad](SECURITY.md)
- [Documentación de la API de TradeStation](https://api.tradestation.com/docs/specification/)
- [Protocolo de Contexto de Modelo](https://modelcontextprotocol.io/)
