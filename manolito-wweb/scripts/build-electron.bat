@echo off
chcp 65001 >nul
echo ========================================
echo 🤖 CONSTRUYENDO APLICACIÓN ELECTRON
echo ========================================
echo.

REM Navegar al directorio del proyecto
cd /d "%~dp0.."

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
echo - dist\Manolito Bot Setup.exe (instalador)
echo - dist\win-unpacked\Manolito Bot.exe (ejecutable portable)
echo.
echo 🚀 Para ejecutar la aplicación:
echo 1. Doble clic en "dist\win-unpacked\Manolito Bot.exe"
echo 2. O instala usando "dist\Manolito Bot Setup.exe"
echo.
pause 