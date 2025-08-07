# 🏗️ Estructura del Proyecto Manolito Bot

## 📁 Estructura Modular Monolítica

```
manolito-wweb/
├── 📁 src/                          # Código fuente principal
│   ├── 📁 core/                     # Lógica central del bot
│   │   ├── bot.js                   # Lógica principal del bot WhatsApp
│   │   ├── menu.js                  # Gestión del menú interactivo
│   │   └── session.js               # Gestión de sesiones
│   ├── 📁 ui/                       # Interfaz de usuario
│   │   ├── main-window.js           # Ventana principal de Electron
│   │   ├── index.html               # Interfaz HTML principal
│   │   └── styles.css               # Estilos CSS
│   ├── 📁 config/                   # Configuraciones
│   │   ├── menu.json                # Configuración del menú
│   │   └── settings.json            # Configuración general
│   └── 📁 utils/                    # Utilidades
│       ├── logger.js                # Sistema de logging
│       └── helpers.js               # Funciones auxiliares
├── 📁 scripts/                      # Scripts de automatización
│   ├── install.bat                  # Instalador principal
│   ├── run.bat                      # Ejecutor del bot
│   ├── diagnose.bat                 # Diagnóstico de problemas
│   ├── repair.bat                   # Reparador automático
│   └── clean.bat                    # Limpiador del proyecto
├── 📁 docs/                         # Documentación
│   ├── README.md                    # Documentación principal
│   ├── INSTALL.md                   # Guía de instalación
│   ├── TROUBLESHOOTING.md           # Solución de problemas
│   └── API.md                       # Documentación de la API
├── 📁 dist/                         # Archivos de distribución
│   └── ManolitoBot.exe              # Ejecutable final
├── package.json                     # Configuración del proyecto
├── pkg-config.json                  # Configuración de pkg
└── .gitignore                       # Archivos ignorados por Git
```

## 🎯 Beneficios de esta Estructura

### ✅ **Organización Clara**
- Separación lógica por funcionalidad
- Fácil navegación y mantenimiento
- Estructura escalable

### ✅ **Modularidad**
- Cada módulo tiene responsabilidades específicas
- Fácil de testear individualmente
- Reutilización de código

### ✅ **Mantenibilidad**
- Código organizado y documentado
- Fácil de actualizar y modificar
- Estructura profesional

### ✅ **Escalabilidad**
- Fácil agregar nuevas funcionalidades
- Estructura preparada para crecimiento
- Separación de concerns

## 🔧 Módulos Principales

### 📁 **core/** - Lógica Central
- **bot.js**: Lógica principal del bot de WhatsApp
- **menu.js**: Gestión del sistema de menús
- **session.js**: Manejo de sesiones y autenticación

### 📁 **ui/** - Interfaz de Usuario
- **main-window.js**: Configuración de la ventana de Electron
- **index.html**: Interfaz gráfica principal
- **styles.css**: Estilos y diseño

### 📁 **config/** - Configuraciones
- **menu.json**: Estructura del menú del Centro de Estudiantes
- **settings.json**: Configuraciones generales del bot

### 📁 **utils/** - Utilidades
- **logger.js**: Sistema de logging y debugging
- **helpers.js**: Funciones auxiliares reutilizables

### 📁 **scripts/** - Automatización
- Scripts .bat para instalación, ejecución y mantenimiento
- Automatización completa del flujo de trabajo

## 🚀 Flujo de Trabajo

1. **Instalación**: `scripts/install.bat`
2. **Ejecución**: `scripts/run.bat`
3. **Diagnóstico**: `scripts/diagnose.bat`
4. **Reparación**: `scripts/repair.bat`
5. **Limpieza**: `scripts/clean.bat`

## 📋 Convenciones de Nomenclatura

- **Archivos**: camelCase (ej: `mainWindow.js`)
- **Carpetas**: kebab-case (ej: `core/`, `ui/`)
- **Scripts**: descriptivos (ej: `install.bat`, `run.bat`)
- **Configuraciones**: descriptivos (ej: `menu.json`, `settings.json`)

---

**Desarrollado para el Centro de Estudiantes FAD** 🎓 