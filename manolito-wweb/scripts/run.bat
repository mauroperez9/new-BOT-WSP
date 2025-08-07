@echo off
chcp 65001 >nul
echo ========================================
echo 🤖 EJECUTANDO MANOLITO BOT
echo ========================================
echo.

echo 🔍 Verificando archivos necesarios...

if not exist "dist\ManolitoBot.exe" (
    echo ❌ No se encontró dist\ManolitoBot.exe
    echo 🔧 Ejecuta primero "install.bat"
    pause
    exit /b 1
)

if not exist "src\core\bot.js" (
    echo ❌ No se encontró src\core\bot.js
    echo 🔧 Ejecuta primero "install.bat"
    pause
    exit /b 1
)

if not exist "src\config\menu.json" (
    echo ❌ No se encontró src\config\menu.json
    echo 🔧 Ejecuta primero "install.bat"
    pause
    exit /b 1
)

echo ✅ Todos los archivos necesarios encontrados
echo.
echo 🚀 Iniciando Manolito Bot...
echo.
echo 📱 Escanea el código QR que aparecerá
echo 🔄 Si el QR expira, espera uno nuevo
echo ⏹️ Para cerrar, cierra la ventana del bot
echo.

start "" "dist\ManolitoBot.exe"

echo ✅ Bot iniciado correctamente
echo.
pause 