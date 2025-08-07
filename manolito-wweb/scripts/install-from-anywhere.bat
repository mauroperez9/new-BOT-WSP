@echo off
chcp 65001 >nul
echo ========================================
echo 🤖 INSTALADOR MANOLITO BOT (DESDE CUALQUIER UBICACIÓN)
echo ========================================
echo.

REM Obtener la ruta del script actual
set "SCRIPT_DIR=%~dp0"
set "PROJECT_DIR=%SCRIPT_DIR%.."

echo 🔍 Navegando al directorio del proyecto...
cd /d "%PROJECT_DIR%"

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
echo 🔨 Construyendo ejecutable...
npm run build-pkg

if %errorlevel% neq 0 (
    echo ❌ Error al construir el ejecutable
    pause
    exit /b 1
)

echo ✅ Ejecutable construido correctamente

echo.
echo 🎉 ¡Instalación completada!
echo.
echo 📁 Archivos creados:
echo - dist\ManolitoBot.exe (ejecutable principal)
echo - src\core\bot.js (lógica del bot)
echo - src\config\menu.json (menú de opciones)
echo.
echo 🚀 Para ejecutar el bot:
echo 1. Doble clic en "dist\ManolitoBot.exe"
echo 2. O ejecuta "scripts\run.bat"
echo 3. O ejecuta "scripts\run-from-anywhere.bat" desde cualquier ubicación
echo.
pause 