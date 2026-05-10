# Servidor MCP de TradeStation — Configuración del Proyecto Python (pyproject.toml)

> Fuente original: https://github.com/theelderwand/tradestation-mcp/blob/main/pyproject.toml
> **Nota:** Este archivo se mantiene en su formato original TOML ya que es un archivo de configuración técnica que debe permanecer funcional. Los comentarios están traducidos al español.

```toml
[project]
name = "tradestation-mcp"
version = "1.0.0"
# Descripción: Servidor MCP para la API de TradeStation - Datos de Mercado, Corretaje y Ejecución de Órdenes
description = "MCP Server for TradeStation API - Market Data, Brokerage, and Order Execution"
readme = "README.md"
license = "MIT"
# Requiere Python 3.10 o superior
requires-python = ">=3.10"
authors = [
    { name = "theelderwand" },
]
# Palabras clave: tradestation, mcp, protocolo-de-contexto-de-modelo, trading, acciones, opciones, corretaje, datos-de-mercado
keywords = [
    "tradestation", "mcp", "model-context-protocol",
    "trading", "stocks", "options", "brokerage", "market-data",
]
# Clasificadores del proyecto
classifiers = [
    "Development Status :: 5 - Production/Stable",        # Estado: Producción/Estable
    "Intended Audience :: Developers",                      # Audiencia: Desarrolladores
    "Intended Audience :: Financial and Insurance Industry", # Audiencia: Industria Financiera
    "Operating System :: OS Independent",                   # Sistema Operativo: Independiente
    "Programming Language :: Python :: 3",
    "Programming Language :: Python :: 3.10",
    "Programming Language :: Python :: 3.11",
    "Programming Language :: Python :: 3.12",
    "Programming Language :: Python :: 3.13",
    "Topic :: Office/Business :: Financial :: Investment",   # Tema: Inversiones
]

# Dependencias principales
dependencies = [
    "mcp[cli]>=1.2.0",        # SDK del Protocolo MCP
    "httpx>=0.27.0",           # Cliente HTTP asíncrono
    "python-dotenv>=1.0.0",    # Carga de variables de entorno desde .env
]

# Dependencias opcionales de desarrollo
[project.optional-dependencies]
dev = [
    "ruff>=0.4.0",            # Verificador de código y formateador
    "pytest>=8.0",             # Marco de pruebas
    "pytest-asyncio>=0.23",    # Soporte asíncrono para pruebas
    "build>=1.0",              # Herramienta de construcción de paquetes
]

# Punto de entrada del comando
[project.scripts]
tradestation-mcp = "tradestation_mcp.server:main"

# URLs del proyecto
[project.urls]
Homepage = "https://github.com/theelderwand/tradestation-mcp"
Repository = "https://github.com/theelderwand/tradestation-mcp"
Issues = "https://github.com/theelderwand/tradestation-mcp/issues"
Changelog = "https://github.com/theelderwand/tradestation-mcp/blob/main/CHANGELOG.md"

# Sistema de construcción
[build-system]
requires = ["setuptools>=68.0"]
build-backend = "setuptools.build_meta"

# Configuración de paquetes
[tool.setuptools.packages.find]
where = ["src"]

# Configuración de Ruff (verificador de código)
[tool.ruff]
target-version = "py310"   # Versión objetivo de Python
line-length = 120          # Longitud máxima de línea

[tool.ruff.lint]
select = ["E", "F", "W", "I", "UP", "B", "SIM"]  # Reglas habilitadas

# Configuración de Pytest
[tool.pytest.ini_options]
testpaths = ["tests"]      # Directorio de pruebas
```
