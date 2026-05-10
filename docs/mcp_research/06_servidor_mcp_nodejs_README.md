# Servidor MCP de TradeStation en Node.js (maven81g)

> Fuente original: https://github.com/maven81g/tradestation_mcp

---

Un servidor de Protocolo de Contexto de Modelo (MCP) que proporciona integración con la API de TradeStation para Claude Code y otros clientes MCP.

## Características
- Datos de mercado en tiempo real (cotizaciones, barras, cadenas de opciones)
- Información de cuenta (saldos, posiciones, órdenes)
- Vista previa y validación de órdenes
- Gestión automática de actualización de tokens
- Soporte para entornos de simulación y producción

## Herramientas Disponibles

### Datos de Mercado
- `marketData` - Obtener cotizaciones en tiempo real para símbolos
- `barChart` - Obtener barras/velas históricas de precios
- `getSymbolDetails` - Obtener información detallada del símbolo
- `getOptionExpirations` - Obtener fechas de expiración de opciones disponibles
- `getOptionStrikes` - Obtener precios de ejercicio disponibles para opciones

### Gestión de Cuentas
- `getAccounts` - Listar todas las cuentas de corretaje
- `getBalances` - Obtener saldos de cuenta y poder de compra
- `getPositions` - Obtener posiciones actuales con ganancias/pérdidas
- `getOrders` - Obtener historial de órdenes con filtro de estado opcional
- `getOrderDetails` - Obtener información detallada de una orden específica
- `getExecutions` - Obtener ejecuciones/llenados de una orden específica

### Operaciones con Órdenes
- `confirmOrder` - Vista previa de costos y requisitos de la orden (SOLO LECTURA, no ejecuta operaciones)

## Requisitos Previos
- Node.js 18 o superior
- Cuenta de desarrollador de TradeStation con credenciales API
- Cuenta activa de TradeStation (simulación o producción)

## Instalación
1. Clonar este repositorio:
```bash
git clone <url-del-repositorio>
cd mcp-tradesation
```

2. Instalar dependencias:
```bash
npm install
```

3. Copiar el archivo de entorno de ejemplo:
```bash
cp .env.example .env
```

4. Editar `.env` y agregar tus credenciales de la API de TradeStation:
```env
TRADESTATION_CLIENT_ID=tu_id_de_cliente_aqui
TRADESTATION_CLIENT_SECRET=tu_secreto_de_cliente_aqui
TRADESTATION_REFRESH_TOKEN=tu_token_de_actualizacion_aqui
TRADESTATION_REDIRECT_URI=http://localhost:3000/callback
```

5. Compilar el servidor:
```bash
npm run build
```

## Obtener Credenciales de la API de TradeStation
1. Ir al [Portal de Desarrolladores de TradeStation](https://developer.tradestation.com/)
2. Crear una nueva aplicación para obtener tu ID de Cliente y Secreto de Cliente
3. Completar el flujo OAuth para obtener un token de actualización
4. Agregar las credenciales a tu archivo `.env`

## Configurar en Claude Code
Agregar lo siguiente a tu archivo de configuración MCP de Claude Code:

**macOS/Linux:** `~/.config/claude-code/mcp_config.json`
**Windows:** `%APPDATA%\claude-code\mcp_config.json`

```json
{
  "mcpServers": {
    "tradestation": {
      "command": "node",
      "args": ["/ruta/a/mcp-tradesation/build/index.js"],
      "env": {
        "TRADESTATION_CLIENT_ID": "tu_id_de_cliente_aqui",
        "TRADESTATION_CLIENT_SECRET": "tu_secreto_de_cliente_aqui",
        "TRADESTATION_REFRESH_TOKEN": "tu_token_de_actualizacion_aqui",
        "TRADESTATION_REDIRECT_URI": "http://localhost:3000/callback"
      }
    }
  }
}
```

Alternativamente, si tienes un archivo `.env` en el directorio del proyecto, puedes omitir la sección `env` y el servidor cargará automáticamente las credenciales desde el archivo `.env`.

## Uso
Una vez configurado, las herramientas MCP estarán automáticamente disponibles en Claude Code. Puedes usarlas así:
```
Obtén una cotización para SPY
Muéstrame un gráfico de 5 minutos para AAPL con las últimas 20 barras
¿Cuáles son mis saldos de cuenta?
Lista mis posiciones actuales
Vista previa de una orden para comprar 100 acciones de SPY a precio de mercado
```

## Estructura del Proyecto
```
mcp-tradesation/
├── src/
│   ├── index.ts           # Implementación principal del servidor MCP
│   └── test-*.js          # Scripts de prueba para endpoints de la API
├── build/                 # Salida de JavaScript compilado
├── .env.example          # Configuración de entorno de ejemplo
├── package.json          # Dependencias del paquete y scripts
└── tsconfig.json         # Configuración de TypeScript
```

## Pruebas
El proyecto incluye varios scripts de prueba para verificar la funcionalidad de la API:
```bash
# Probar actualización de token y acceso básico a la API
node src/quick-token-test.js

# Probar todas las funciones del servidor MCP
node src/test-mcp-functions.js

# Probar endpoints específicos
node src/test-specific-endpoints.js
```

## Variables de Entorno

| Variable | Requerida | Descripción |
|----------|-----------|-------------|
| `TRADESTATION_CLIENT_ID` | Sí | Tu ID de cliente de la API de TradeStation |
| `TRADESTATION_CLIENT_SECRET` | Sí | Tu secreto de cliente de la API de TradeStation |
| `TRADESTATION_REFRESH_TOKEN` | Sí | Token de actualización OAuth para autenticación |
| `TRADESTATION_REDIRECT_URI` | Sí | URI de redirección OAuth (debe coincidir con la configuración de la app) |
| `TRADESTATION_ACCOUNT_ID` | No | ID de cuenta predeterminado para operaciones |
| `TRADESTATION_ENV` | No | Entorno: 'simulation' o 'production' (predeterminado: simulation) |

## Solución de Problemas

### Errores de Token
Si ves errores de autenticación:
1. Verifica que tus credenciales en el archivo `.env` sean correctas
2. Asegúrate de que tu token de actualización no haya expirado
3. Comprueba que tu cuenta de TradeStation tenga el acceso API habilitado

### Errores de Compilación
Si la compilación falla:
1. Asegúrate de tener Node.js 18 o superior instalado
2. Elimina los directorios `node_modules` y `build`
3. Ejecuta `npm install` de nuevo
4. Ejecuta `npm run build`

### Problemas de Conexión MCP
Si Claude Code no puede conectarse al servidor:
1. Verifica que la ruta a `build/index.js` en tu configuración MCP sea correcta
2. Comprueba que el servidor se compiló exitosamente (`build/index.js` existe)
3. Revisa los registros de Claude Code en busca de mensajes de error

## Licencia
ISC
