# Protocolo de Contexto de Modelo (MCP) — ¿Qué es el MCP?

> Fuente original: https://modelcontextprotocol.io/ y https://modelcontextprotocol.io/introduction

---

## ¿Qué es el Protocolo de Contexto de Modelo (MCP)?

MCP es un estándar abierto que conecta sistemas de IA con herramientas externas y fuentes de datos.

## ¿Qué puede habilitar el MCP?

- Los agentes pueden acceder a tu Google Calendar y Notion, actuando como un asistente de IA más personalizado.
- Claude Code puede generar una aplicación web completa usando un diseño de Figma.
- Los chatbots empresariales pueden conectarse a múltiples bases de datos en una organización, permitiendo a los usuarios analizar datos usando chat.
- Los modelos de IA pueden crear diseños 3D en Blender e imprimirlos usando una impresora 3D.

## ¿Por qué importa el MCP?

- **Desarrolladores**: MCP reduce el tiempo de desarrollo y la complejidad al construir o integrarse con una aplicación o agente de IA.
- **Aplicaciones o agentes de IA**: MCP proporciona acceso a un ecosistema de fuentes de datos, herramientas y aplicaciones que mejorarán las capacidades y la experiencia del usuario final.
- **Usuarios finales**: MCP resulta en aplicaciones o agentes de IA más capaces que pueden acceder a tus datos y tomar acciones en tu nombre cuando sea necesario.

## Amplio Soporte del Ecosistema

- [Claude](https://claude.com/docs/connectors/building)
- [ChatGPT](https://developers.openai.com/api/docs/mcp/)
- [Visual Studio Code](https://code.visualstudio.com/docs/copilot/chat/mcp-servers)
- [Cursor](https://cursor.com/docs/context/mcp)
- [MCPJam](https://docs.mcpjam.com/getting-started)
- [muchos otros](https://modelcontextprotocol.io/clients)

## Estructura de la Documentación

- **Primeros pasos**: [¿Qué es MCP?](https://modelcontextprotocol.io/docs/getting-started/intro)
- **Acerca de MCP**:
  - [Arquitectura](https://modelcontextprotocol.io/docs/learn/architecture)
  - [Servidores](https://modelcontextprotocol.io/docs/learn/server-concepts)
  - [Clientes](https://modelcontextprotocol.io/docs/learn/client-concepts)
  - [Versionado](https://modelcontextprotocol.io/docs/learn/versioning)
- **Desarrollar con MCP**:
  - [Conectar a servidores MCP locales](https://modelcontextprotocol.io/docs/develop/connect-local-servers)
  - [Conectar a servidores MCP remotos](https://modelcontextprotocol.io/docs/develop/connect-remote-servers)
  - [Construir con Habilidades de Agente](https://modelcontextprotocol.io/docs/develop/build-with-agent-skills)
  - [Construir un servidor MCP](https://modelcontextprotocol.io/docs/develop/build-server)
  - [SDKs](https://modelcontextprotocol.io/docs/sdk)
- **Herramientas de desarrollo**:
  - [Inspector MCP](https://modelcontextprotocol.io/docs/tools/inspector)
  - [Depuración](https://modelcontextprotocol.io/docs/tools/debugging)
- **Ejemplos**:
  - [Clientes de ejemplo](https://modelcontextprotocol.io/clients)
  - [Servidores de ejemplo](https://modelcontextprotocol.io/examples)
- **Especificación**: [2025-11-25](https://modelcontextprotocol.io/specification/2025-11-25)

## Conceptos Fundamentales del MCP

1. **Recursos**: Datos tipo archivo que pueden ser leídos por los clientes (como respuestas de API o contenido de archivos)
2. **Herramientas**: Funciones que pueden ser invocadas por el LLM (con aprobación del usuario)
3. **Indicaciones**: Plantillas pre-escritas que ayudan a los usuarios a realizar tareas específicas

## Índice de Documentación

Obtén el índice completo de documentación en: https://modelcontextprotocol.io/llms.txt
