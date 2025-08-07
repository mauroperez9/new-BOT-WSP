@echo off
chcp 65001 >nul
echo ========================================
echo 🤖 GENERAR EJECUTABLES PARA DISTRIBUCIÓN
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
echo 🔨 Generando ejecutables...

echo.
echo 📋 Opción 1: Ejecutable simple (pkg)...
npm run build-pkg
if %errorlevel% neq 0 (
    echo ❌ Error al generar ejecutable simple
    pause
    exit /b 1
)

echo ✅ Ejecutable simple generado: dist\ManolitoBot.exe

echo.
echo 📋 Opción 2: Ejecutable con interfaz gráfica (electron-builder)...
npm run build-electron
if %errorlevel% neq 0 (
    echo ❌ Error al generar ejecutable Electron
    pause
    exit /b 1
)

echo ✅ Ejecutable Electron generado: dist\Manolito Bot Setup.exe

echo.
echo 📋 Opción 3: Ejecutable portable (iniciador)...
npm run build-iniciador
if %errorlevel% neq 0 (
    echo ⚠️ Error al generar iniciador, intentando electron-builder...
    npm run build-iniciador-electron
    if %errorlevel% neq 0 (
        echo ❌ Error al generar iniciador
    ) else (
        echo ✅ Iniciador generado: dist\iniciadorbot-portable.exe
    )
) else (
    echo ✅ Iniciador generado: dist\iniciadorbot.exe
)

echo.
echo 🎉 ¡Generación completada!
echo.
echo 📁 Archivos generados en la carpeta dist\:
dir dist\*.exe /b 2>nul
echo.
echo 📦 PARA DISTRIBUCIÓN:
echo.
echo 🚀 DISTRIBUCIÓN SIMPLE (Recomendada):
echo - Copiar toda la carpeta "new BOT WSP"
echo - El usuario ejecuta Zonka-INSTALAR-MANOLITO-BOT.bat
echo.
echo 📦 DISTRIBUCIÓN CON EJECUTABLES:
echo - ManolitoBot.exe (bot simple)
echo - Manolito Bot Setup.exe (instalador completo)
echo - iniciadorbot.exe (portable)
echo.
echo 📋 INSTRUCCIONES PARA EL USUARIO:
echo 1. Descargar los archivos
echo 2. Ejecutar el instalador o el ejecutable
echo 3. Seguir las instrucciones en pantalla
echo.
pause 