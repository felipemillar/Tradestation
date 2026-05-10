# Servidor MCP de TradeStation — Plantilla de Variables de Entorno (.env)

> Fuente original: https://github.com/theelderwand/tradestation-mcp/blob/main/.env.example

---

```env
# Credenciales de la API de TradeStation
# Obtén tu clave API en https://api.tradestation.com/docs/faq#how-do-i-get-an-api-key
TS_CLIENT_ID=tu_clave_api_aqui
TS_CLIENT_SECRET=tu_secreto_api_aqui

# Puerto local para el retorno OAuth (debe coincidir con las URLs de retorno permitidas de tu clave API)
# Puertos permitidos por defecto: 80, 3000, 3001, 8080, 31022
TS_REDIRECT_PORT=3000
```

## Instrucciones

1. Copia este archivo como `.env` en la raíz del proyecto:
   ```bash
   cp .env.example .env
   ```

2. Reemplaza los valores de ejemplo con tus credenciales reales de la API de TradeStation.

3. **Nunca subas el archivo `.env` al control de versiones.** Asegúrate de que esté listado en tu `.gitignore`.

4. El puerto de redirección (3000 por defecto) debe coincidir con la configuración de URLs de retorno de tu aplicación en el Portal de Desarrolladores de TradeStation.
