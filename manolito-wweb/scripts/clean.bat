@echo off
chcp 65001 >nul
echo ========================================
echo 🧹 LIMPIANDO PROYECTO MANOLITO BOT
echo ========================================
echo.

echo 🔍 Eliminando archivos innecesarios...

REM Eliminar archivos de construcción antiguos
if exist "dist" (
    echo 🗑️ Eliminando carpeta dist...
    rmdir /s /q "dist"
)

if exist "dist-simple" (
    echo 🗑️ Eliminando carpeta dist-simple...
    rmdir /s /q "dist-simple"
)

if exist "paquete-completo" (
    echo 🗑️ Eliminando carpeta paquete-completo...
    rmdir /s /q "paquete-completo"
)

REM Eliminar archivos .bat antiguos con nombres confusos
if exist "actualizar-paquete-limpio.bat" (
    echo 🗑️ Eliminando actualizar-paquete-limpio.bat...
    del "actualizar-paquete-limpio.bat"
)

if exist "actualizar-paquete-zonka.bat" (
    echo 🗑️ Eliminando actualizar-paquete-zonka.bat...
    del "actualizar-paquete-zonka.bat"
)

if exist "crear-paquete-zonka.bat" (
    echo 🗑️ Eliminando crear-paquete-zonka.bat...
    del "crear-paquete-zonka.bat"
)

if exist "copiar-paquete-completo.bat" (
    echo 🗑️ Eliminando copiar-paquete-completo.bat...
    del "copiar-paquete-completo.bat"
)

if exist "crear-paquete-completo.bat" (
    echo 🗑️ Eliminando crear-paquete-completo.bat...
    del "crear-paquete-completo.bat"
)

if exist "copiar-paquete-portable.bat" (
    echo 🗑️ Eliminando copiar-paquete-portable.bat...
    del "copiar-paquete-portable.bat"
)

if exist "crear-paquete-portable.bat" (
    echo 🗑️ Eliminando crear-paquete-portable.bat...
    del "crear-paquete-portable.bat"
)

if exist "build-pkg.bat" (
    echo 🗑️ Eliminando build-pkg.bat...
    del "build-pkg.bat"
)

if exist "build-simple-clean.bat" (
    echo 🗑️ Eliminando build-simple-clean.bat...
    del "build-simple-clean.bat"
)

if exist "build-simple.bat" (
    echo 🗑️ Eliminando build-simple.bat...
    del "build-simple.bat"
)

if exist "build-enhanced.bat" (
    echo 🗑️ Eliminando build-enhanced.bat...
    del "build-enhanced.bat"
)

if exist "build.bat" (
    echo 🗑️ Eliminando build.bat...
    del "build.bat"
)

if exist "install-simple.bat" (
    echo 🗑️ Eliminando install-simple.bat...
    del "install-simple.bat"
)

REM Eliminar archivos de configuración duplicados
if exist "electron-builder-enhanced.json" (
    echo 🗑️ Eliminando electron-builder-enhanced.json...
    del "electron-builder-enhanced.json"
)

if exist "electron-builder-simple.json" (
    echo 🗑️ Eliminando electron-builder-simple.json...
    del "electron-builder-simple.json"
)

if exist "pkg-config.json" (
    echo 🗑️ Eliminando pkg-config.json...
    del "pkg-config.json"
)

REM Eliminar archivos principales duplicados
if exist "electron-main-enhanced.js" (
    echo 🗑️ Eliminando electron-main-enhanced.js...
    del "electron-main-enhanced.js"
)

if exist "electron-main-simple.js" (
    echo 🗑️ Eliminando electron-main-simple.js...
    del "electron-main-simple.js"
)

if exist "electron-main-portable.js" (
    echo 🗑️ Eliminando electron-main-portable.js...
    del "electron-main-portable.js"
)

if exist "electron-main.js" (
    echo 🗑️ Eliminando electron-main.js...
    del "electron-main.js"
)

if exist "electron-main-standalone.js" (
    echo 🗑️ Eliminando electron-main-standalone.js...
    del "electron-main-standalone.js"
)

REM Eliminar archivos HTML duplicados
if exist "index-enhanced.html" (
    echo 🗑️ Eliminando index-enhanced.html...
    del "index-enhanced.html"
)

if exist "index.html" (
    echo 🗑️ Eliminando index.html...
    del "index.html"
)

if exist "index.js" (
    echo 🗑️ Eliminando index.js...
    del "index.js"
)

if exist "qr-display.js" (
    echo 🗑️ Eliminando qr-display.js...
    del "qr-display.js"
)

REM Eliminar archivos README duplicados
if exist "README-EJECUTABLE.md" (
    echo 🗑️ Eliminando README-EJECUTABLE.md...
    del "README-EJECUTABLE.md"
)

if exist "README-QR-DISPLAY.md" (
    echo 🗑️ Eliminando README-QR-DISPLAY.md...
    del "README-QR-DISPLAY.md"
)

if exist "INSTRUCCIONES-INSTALACION.md" (
    echo 🗑️ Eliminando INSTRUCCIONES-INSTALACION.md...
    del "INSTRUCCIONES-INSTALACION.md"
)

if exist "COMO-MOVER-EJECUTABLE.md" (
    echo 🗑️ Eliminando COMO-MOVER-EJECUTABLE.md...
    del "COMO-MOVER-EJECUTABLE.md"
)

echo.
echo ✅ Limpieza completada
echo.
echo 📁 Archivos principales que quedan:
echo - INSTALAR-TODO.bat (instalador principal)
echo - EJECUTAR-BOT.bat (ejecutor del bot)
echo - electron-main-fixed.js (archivo principal corregido)
echo - qr-bot-simple.js (lógica del bot)
echo - menu.json (menú de opciones)
echo - package.json (configuración del proyecto)
echo.
echo 🚀 Para continuar:
echo 1. Ejecuta "INSTALAR-TODO.bat" para instalar dependencias
echo 2. Ejecuta "EJECUTAR-BOT.bat" para iniciar el bot
echo.
pause 