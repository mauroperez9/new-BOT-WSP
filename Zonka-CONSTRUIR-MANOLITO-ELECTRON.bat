@echo off
chcp 65001 >nul
echo ========================================
echo 🤖 CONSTRUIR MANOLITO BOT (ELECTRON)
echo ========================================
echo.

REM Navegar al directorio del proyecto
cd /d "%~dp0manolito-wweb"

echo 🔍 Verificando Node.js...
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js no está instalado
    echo 📥 Descargando Node.js...
    echo Por favor, descarga e instala Node.js desde: https://nodejs.org/
    echo Luego ejecuta este script nuevamente.
    pause
    exit /b 1
)

echo ✅ Node.js encontrado
node --version

echo.
echo 📦 Instalando dependencias...
npm install

if %errorlevel% neq 0 (
    echo ❌ Error al instalar dependencias
    pause
    exit /b 1
)

echo ✅ Dependencias instaladas correctamente

echo.
echo 🔨 Construyendo aplicación Electron...
npm run build-electron

if %errorlevel% neq 0 (
    echo ❌ Error al construir la aplicación
    pause
    exit /b 1
)

echo ✅ Aplicación construida correctamente

echo.
echo 🎉 ¡Construcción completada!
echo.
echo 📁 Archivos creados:
echo - manolito-wweb\dist\Manolito Bot Setup.exe (instalador)
echo - manolito-wweb\dist\win-unpacked\Manolito Bot.exe (ejecutable portable)
echo.
echo 🚀 Para ejecutar la aplicación:
echo 1. Doble clic en "manolito-wweb\dist\win-unpacked\Manolito Bot.exe"
echo 2. O instala usando "manolito-wweb\dist\Manolito Bot Setup.exe"
echo 3. O ejecuta "EJECUTAR-MANOLITO-ELECTRON.bat" para modo desarrollo
echo.
pause 