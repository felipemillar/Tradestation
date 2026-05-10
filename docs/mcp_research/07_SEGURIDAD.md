# Servidor MCP de TradeStation — Política de Seguridad

> Fuente original: https://github.com/theelderwand/tradestation-mcp/blob/main/SECURITY.md

---

## Importante: Este Servidor Coloca Órdenes Reales

Este servidor MCP se conecta a la **API de producción de TradeStation**. Todas las órdenes colocadas a través de `place_order` y `place_group_order` son **órdenes reales en vivo** que se ejecutarán en el mercado.

## Almacenamiento de Tokens

Los tokens OAuth (incluyendo tokens de actualización) se almacenan en texto plano en:
```
~/.tradestation_mcp_tokens.json
```

Este archivo contiene tu token de actualización, que se puede usar para obtener nuevos tokens de acceso y acceder a tu cuenta de corretaje. Protege este archivo:

- Asegúrate de que tu directorio personal tenga permisos apropiados
- No subas este archivo al control de versiones (está en `.gitignore`)
- Elimina este archivo para revocar el acceso: el servidor pedirá re-autenticación en el próximo inicio

## Variables de Entorno

Tus credenciales de la API (`TS_CLIENT_ID`, `TS_CLIENT_SECRET`) nunca deben ser subidas al control de versiones:

- Usa archivos `.env` (excluidos via `.gitignore`)
- Usa variables de entorno o gestores de secretos en producción
- Nunca codifiques credenciales directamente en archivos fuente

## Versiones Soportadas

| Versión | Soportada |
| ------- | --------- |
| 1.x     | Sí        |

## Reportar una Vulnerabilidad

Si descubres una vulnerabilidad de seguridad, por favor repórtala responsablemente:

1. **NO** abras un problema público en GitHub
2. Correo: **[Crea un aviso de seguridad privado](https://github.com/theelderwand/tradestation-mcp/security/advisories/new)** en GitHub
3. Incluye:
   - Descripción de la vulnerabilidad
   - Pasos para reproducir
   - Impacto potencial
   - Corrección sugerida (si la hay)

Deberías recibir una respuesta dentro de **48 horas**. Trabajaremos contigo para entender y abordar el problema antes de cualquier divulgación pública.

## Mejores Prácticas para Usuarios

1. **Usa restricciones de herramientas** en tu cliente MCP para prevenir colocación de órdenes no intencionada:
   ```bash
   # Permitir todas las herramientas excepto colocación de órdenes
   copilot --allow-tool 'tradestation' --deny-tool 'tradestation(place_order)' --deny-tool 'tradestation(place_group_order)'
   ```

2. **Revisa las órdenes antes de confirmar** — siempre usa `confirm_order` antes de `place_order`

3. **Usa una cuenta de simulación** para pruebas cuando sea posible

4. **Monitorea tus posiciones** — los LLMs pueden cometer errores; siempre verifica las operaciones de forma independiente

5. **Rota los tokens de actualización** — contacta a Experiencia del Cliente de TradeStation para habilitar la rotación de tokens de actualización (expiración de 30 minutos)
