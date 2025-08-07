@echo off
chcp 65001 >nul
echo ========================================
echo 🤖 EJECUTAR MANOLITO BOT
echo ========================================
echo.

REM Navegar al directorio del proyecto
cd /d "%~dp0manolito-wweb"

echo 🔍 Verificando archivos necesarios...

if not exist "dist\ManolitoBot.exe" (
    echo ❌ No se encontró dist\ManolitoBot.exe
    echo 🔧 Ejecutando instalador automáticamente...
    echo.
    call scripts\install.bat
    if %errorlevel% neq 0 (
        echo ❌ Error en la instalación
        pause
        exit /b 1
    )
)

echo ✅ Ejecutable encontrado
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