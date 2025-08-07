@echo off
chcp 65001 >nul
echo ========================================
echo 🤖 INSTALAR MANOLITO BOT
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
echo - manolito-wweb\dist\ManolitoBot.exe (ejecutable principal)
echo - manolito-wweb\src\core\bot.js (lógica del bot)
echo - manolito-wweb\src\config\menu.json (menú de opciones)
echo.
echo 🚀 Para ejecutar el bot:
echo 1. Doble clic en "EJECUTAR-MANOLITO-BOT.bat"
echo 2. O ejecuta "manolito-wweb\dist\ManolitoBot.exe"
echo 3. O ejecuta "manolito-wweb\scripts\run.bat"
echo.
pause 