@echo off
chcp 65001 >nul
echo ========================================
echo 🤖 EJECUTANDO MANOLITO BOT (ELECTRON)
echo ========================================
echo.

REM Navegar al directorio del proyecto
cd /d "%~dp0.."

echo 🔍 Verificando archivos necesarios...

if not exist "index.js" (
    echo ❌ No se encontró index.js
    echo 🔧 Ejecuta primero "scripts\install.bat"
    pause
    exit /b 1
)

if not exist "src\ui\index.html" (
    echo ❌ No se encontró src\ui\index.html
    echo 🔧 Ejecuta primero "scripts\install.bat"
    pause
    exit /b 1
)

echo ✅ Todos los archivos necesarios encontrados
echo.
echo 🚀 Iniciando Manolito Bot con interfaz gráfica...
echo.
echo 📱 La aplicación se abrirá en una ventana
echo 🔄 Si el QR expira, se generará uno nuevo automáticamente
echo ⏹️ Para cerrar, cierra la ventana de la aplicación
echo.

npm run electron

echo ✅ Aplicación cerrada
echo.
pause 