@echo off
chcp 65001 >nul
echo ========================================
echo 🔧 SOLUCIONADOR DE ERRORES MANOLITO BOT
echo ========================================
echo.

echo 🔍 Diagnóstico del sistema...

REM Verificar Node.js
echo 📋 Verificando Node.js...
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js no está instalado
    echo 📥 Descarga Node.js desde: https://nodejs.org/
    echo Instala la versión LTS y ejecuta este script nuevamente.
    pause
    exit /b 1
) else (
    echo ✅ Node.js encontrado
    node --version
)

echo.
echo 🔍 Verificando archivos necesarios...

REM Verificar archivos críticos
if not exist "package.json" (
    echo ❌ No se encontró package.json
    echo 🔧 Reinstala el proyecto desde el repositorio
    pause
    exit /b 1
)

if not exist "qr-bot-simple.js" (
    echo ❌ No se encontró qr-bot-simple.js
    echo 🔧 Reinstala el proyecto desde el repositorio
    pause
    exit /b 1
)

if not exist "menu.json" (
    echo ❌ No se encontró menu.json
    echo 🔧 Reinstala el proyecto desde el repositorio
    pause
    exit /b 1
)

echo ✅ Archivos críticos encontrados

echo.
echo 🧹 Limpiando archivos temporales...

REM Limpiar archivos de sesión si hay problemas
if exist ".wwebjs_auth" (
    echo 🗑️ Eliminando datos de sesión anteriores...
    rmdir /s /q ".wwebjs_auth"
)

if exist ".wwebjs_cache" (
    echo 🗑️ Eliminando caché anterior...
    rmdir /s /q ".wwebjs_cache"
)

REM Eliminar node_modules si hay problemas
if exist "node_modules" (
    echo 🗑️ Eliminando node_modules...
    rmdir /s /q "node_modules"
)

echo.
echo 📦 Reinstalando dependencias...

REM Reinstalar dependencias
npm install

if %errorlevel% neq 0 (
    echo ❌ Error al instalar dependencias
    echo 🔧 Intenta ejecutar como administrador
    pause
    exit /b 1
)

echo ✅ Dependencias instaladas correctamente

echo.
echo 🔨 Reconstruyendo ejecutable...

REM Reconstruir ejecutable
npm run build-pkg

if %errorlevel% neq 0 (
    echo ❌ Error al construir ejecutable
    echo 🔧 Verifica que tienes permisos de administrador
    pause
    exit /b 1
)

echo ✅ Ejecutable reconstruido correctamente

echo.
echo 🧪 Probando ejecutable...

REM Probar ejecutable
if exist "ManolitoBot.exe" (
    echo ✅ ManolitoBot.exe encontrado
    echo 📏 Tamaño: 
    dir "ManolitoBot.exe" | find "ManolitoBot.exe"
) else (
    echo ❌ No se encontró ManolitoBot.exe
    pause
    exit /b 1
)

echo.
echo 🎉 ¡Problemas solucionados!
echo.
echo 📋 Resumen de acciones realizadas:
echo ✅ Node.js verificado
echo ✅ Archivos críticos verificados
echo ✅ Datos de sesión limpiados
echo ✅ Dependencias reinstaladas
echo ✅ Ejecutable reconstruido
echo.
echo 🚀 Para usar el bot:
echo 1. Ejecuta "EJECUTAR-BOT.bat"
echo 2. O haz doble clic en "ManolitoBot.exe"
echo.
echo 💡 Si el problema persiste:
echo - Ejecuta este script como administrador
echo - Verifica tu antivirus no bloquee el ejecutable
echo - Asegúrate de tener conexión a internet
echo.
pause 