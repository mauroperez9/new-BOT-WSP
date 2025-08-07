# 🤖 Manolito Bot - WhatsApp

Bot de WhatsApp con interfaz gráfica para el Centro de Estudiantes FAD.

## 📋 Requisitos

- **Node.js** (versión 18 o superior)
- **Windows 10/11**

## 🚀 Instalación Rápida

### Opción 1: Instalación Automática (Recomendada)
1. Descarga e instala [Node.js](https://nodejs.org/) si no lo tienes
2. Ejecuta `INSTALAR-TODO.bat` como administrador
3. Espera a que se complete la instalación
4. Ejecuta `EJECUTAR-BOT.bat` para iniciar el bot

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
├── INSTALAR-TODO.bat          # Instalador automático
├── EJECUTAR-BOT.bat           # Ejecutor del bot
├── LIMPIAR-PROYECTO.bat       # Limpiador de archivos
├── electron-main-fixed.js     # Archivo principal (corregido)
├── qr-bot-simple.js           # Lógica del bot WhatsApp
├── menu.json                  # Menú de opciones
├── package.json               # Configuración del proyecto
└── README.md                  # Este archivo
```

## 🔧 Solución de Problemas

### El ejecutable se cierra inmediatamente
- Ejecuta `INSTALAR-TODO.bat` para reinstalar dependencias
- Verifica que Node.js esté instalado correctamente
- Asegúrate de ejecutar como administrador

### Error de dependencias
- Elimina la carpeta `node_modules`
- Ejecuta `npm install` nuevamente
- O usa `INSTALAR-TODO.bat`

### QR no aparece
- Verifica la conexión a internet
- Reinicia el bot con el botón "🔄 Reiniciar Bot"
- Espera unos segundos para que genere un nuevo QR

## 📱 Uso del Bot

1. **Iniciar**: Ejecuta `EJECUTAR-BOT.bat`
2. **Escanear QR**: Usa WhatsApp en tu teléfono para escanear el código QR
3. **Usar**: Envía "hola" al bot para comenzar
4. **Navegar**: Sigue las opciones del menú

## 🎯 Funcionalidades

- **Menú Interactivo**: Navegación por opciones numeradas
- **Información FAD**: Trámites, contactos, becas, etc.
- **Control de Spam**: Protección contra mensajes rápidos
- **Interfaz Gráfica**: Ventana con estado del bot y QR
- **Reinicio de Sesión**: Comando "reset" para reiniciar

## 🔄 Comandos Especiales

- `hola` - Reinicia al menú principal
- `reset` - Reinicia la sesión de WhatsApp

## 📞 Soporte

Si tienes problemas:
1. Ejecuta `LIMPIAR-PROYECTO.bat`
2. Ejecuta `INSTALAR-TODO.bat`
3. Ejecuta `EJECUTAR-BOT.bat`

## 📝 Notas

- El bot usa autenticación local (no requiere credenciales)
- Los datos de sesión se guardan en `.wwebjs_auth/`
- Para cambiar el menú, edita `menu.json`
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

---

**Desarrollado para el Centro de Estudiantes FAD** 🎓