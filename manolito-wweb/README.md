# 🤖 Manolito Bot - WhatsApp

Bot de WhatsApp con interfaz gráfica para el Centro de Estudiantes FAD.

## 📋 Requisitos

- **Node.js** (versión 18 o superior)
- **Windows 10/11**

## 🚀 Instalación Rápida

### Opción 1: Instalación Automática (Recomendada)
1. Descarga e instala [Node.js](https://nodejs.org/) si no lo tienes
2. Ejecuta `scripts/install.bat` como administrador
3. Espera a que se complete la instalación
4. Ejecuta `scripts/run.bat` para iniciar el bot

### Opción 2: Instalación Manual
```bash
# Instalar dependencias
npm install

# Construir ejecutable
npm run build-pkg

# Ejecutar el bot
npm start
```

## 📁 Estructura del Proyecto

```
manolito-wweb/
├── 📁 src/                          # Código fuente principal
│   ├── 📁 core/                     # Lógica central del bot
│   │   ├── bot.js                   # Lógica principal del bot WhatsApp
│   │   ├── menu.js                  # Gestión del menú interactivo
│   │   └── session.js               # Gestión de sesiones
│   ├── 📁 ui/                       # Interfaz de usuario
│   │   ├── main-window.js           # Ventana principal de Electron
│   │   └── index.html               # Interfaz HTML principal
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
│   └── STRUCTURE.md                 # Estructura del proyecto
├── 📁 dist/                         # Archivos de distribución
│   └── ManolitoBot.exe              # Ejecutable final
├── package.json                     # Configuración del proyecto
└── pkg-config-optimized.json        # Configuración de pkg
```

## 🔧 Solución de Problemas

### El ejecutable se cierra inmediatamente
- Ejecuta `scripts/repair.bat` para reparar automáticamente
- Verifica que Node.js esté instalado correctamente
- Asegúrate de ejecutar como administrador

### Error de dependencias
- Elimina la carpeta `node_modules`
- Ejecuta `npm install` nuevamente
- O usa `scripts/install.bat`

### QR no aparece
- Verifica la conexión a internet
- Reinicia el bot con el botón "🔄 Reiniciar Bot"
- Espera unos segundos para que genere un nuevo QR

## 📱 Uso del Bot

1. **Iniciar**: Ejecuta `scripts/run.bat`
2. **Escanear QR**: Usa WhatsApp en tu teléfono para escanear el código QR
3. **Usar**: Envía "hola" al bot para comenzar
4. **Navegar**: Sigue las opciones del menú

## 🎯 Funcionalidades

- **Menú Interactivo**: Navegación por opciones numeradas
- **Información FAD**: Trámites, contactos, becas, etc.
- **Control de Spam**: Protección contra mensajes rápidos
- **Interfaz Gráfica**: Ventana con estado del bot y QR
- **Reinicio de Sesión**: Comando "reset" para reiniciar
- **Sistema de Logging**: Registro completo de actividades
- **Gestión de Sesiones**: Manejo automático de autenticación

## 🔄 Comandos Especiales

- `hola` - Reinicia al menú principal
- `reset` - Reinicia la sesión de WhatsApp

## 📞 Soporte

Si tienes problemas:
1. Ejecuta `scripts/diagnose.bat` para diagnosticar
2. Ejecuta `scripts/repair.bat` para reparar
3. Si persiste, ejecuta `scripts/fix.bat`
4. Si continúa, ejecuta `scripts/clean.bat`
5. Luego `scripts/install.bat` nuevamente

## 📝 Notas

- El bot usa autenticación local (no requiere credenciales)
- Los datos de sesión se guardan en `.wwebjs_auth/`
- Los logs se guardan en `logs/bot.log`
- Para cambiar el menú, edita `src/config/menu.json`
- El bot funciona en segundo plano con interfaz gráfica

## 🆘 Troubleshooting

### Error: "Cannot find module"
```bash
npm install
npm run build-pkg
```

### Error: "Port already in use"
- Cierra otras instancias del bot
- Reinicia el bot

### Error: "Authentication failed"
- Usa el comando "reset" en WhatsApp
- O elimina la carpeta `.wwebjs_auth/`

## 🏗️ Arquitectura Modular

Este proyecto sigue una **arquitectura modular monolítica** que permite:

- ✅ **Organización Clara**: Separación lógica por funcionalidad
- ✅ **Modularidad**: Cada módulo tiene responsabilidades específicas
- ✅ **Mantenibilidad**: Código organizado y documentado
- ✅ **Escalabilidad**: Fácil agregar nuevas funcionalidades

### Módulos Principales

- **core/**: Lógica central del bot (bot.js, menu.js, session.js)
- **ui/**: Interfaz de usuario (main-window.js, index.html)
- **config/**: Configuraciones (menu.json, settings.json)
- **utils/**: Utilidades (logger.js, helpers.js)

---

**Desarrollado para el Centro de Estudiantes FAD** 🎓 