@echo off
chcp 65001 >nul
echo ========================================
echo 🤖 EJECUTAR MANOLITO BOT (ELECTRON)
echo ========================================
echo.

REM Navegar al directorio del proyecto
cd /d "%~dp0manolito-wweb"

echo 🔍 Verificando archivos necesarios...

if not exist "index.js" (
    echo ❌ No se encontró index.js
    echo 🔧 Ejecutando instalador automáticamente...
    echo.
    call scripts\install.bat
    if %errorlevel% neq 0 (
        echo ❌ Error en la instalación
        pause
        exit /b 1
    )
)

if not exist "src\ui\index.html" (
    echo ❌ No se encontró src\ui\index.html
    echo 🔧 Ejecutando instalador automáticamente...
    echo.
    call scripts\install.bat
    if %errorlevel% neq 0 (
        echo ❌ Error en la instalación
        pause
        exit /b 1
    )
)

echo ✅ Archivos encontrados
echo.
echo 🚀 Iniciando Manolito Bot con interfaz gráfica...
echo.
echo 📱 La aplicación se abrirá en una ventana moderna
echo 🔄 El QR se mostrará en la interfaz gráfica
echo ⏹️ Para cerrar, cierra la ventana de la aplicación
echo.

npm run electron

echo ✅ Aplicación cerrada
echo.
pause 