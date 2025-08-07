@echo off
chcp 65001 >nul
echo ========================================
echo 🔍 DIAGNÓSTICO DE EJECUTABLES
echo ========================================
echo.

REM Navegar al directorio del proyecto
cd /d "%~dp0.."

echo 📁 Verificando archivos ejecutables...
if exist "dist\iniciadorbot.exe" (
    echo ✅ iniciadorbot.exe encontrado
    echo 📊 Tamaño: 
    dir "dist\iniciadorbot.exe" | find "iniciadorbot.exe"
) else (
    echo ❌ iniciadorbot.exe NO encontrado
)

if exist "dist\ManolitoBot.exe" (
    echo ✅ ManolitoBot.exe encontrado
    echo 📊 Tamaño:
    dir "dist\ManolitoBot.exe" | find "ManolitoBot.exe"
) else (
    echo ❌ ManolitoBot.exe NO encontrado
)

echo.
echo 🔍 Verificando dependencias del sistema...

echo 📦 Verificando Visual C++ Runtime...
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\VisualStudio\14.0\VC\Runtimes\x64" >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Visual C++ 2015-2022 (x64) instalado
) else (
    echo ❌ Visual C++ 2015-2022 (x64) NO encontrado
)

reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\VisualStudio\14.0\VC\Runtimes\x86" >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Visual C++ 2015-2022 (x86) instalado
) else (
    echo ❌ Visual C++ 2015-2022 (x86) NO encontrado
)

echo.
echo 🔍 Verificando Node.js...
node --version >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Node.js instalado
    node --version
) else (
    echo ❌ Node.js NO instalado
)

echo.
echo 🔍 Verificando permisos de archivos...
icacls "dist\iniciadorbot.exe" >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Permisos de iniciadorbot.exe OK
) else (
    echo ❌ Problema con permisos de iniciadorbot.exe
)

echo.
echo 🧪 Probando ejecución con logging...
echo.
echo 📋 Ejecutando iniciadorbot.exe con logging detallado...
echo ⚠️  Si se cierra inmediatamente, revisa el Event Viewer
echo.

REM Crear un script temporal para ejecutar con logging
echo @echo off > temp_test.bat
echo echo Iniciando ejecutable... >> temp_test.bat
echo echo Fecha: %date% %time% >> temp_test.bat
echo echo. >> temp_test.bat
echo "dist\iniciadorbot.exe" >> temp_test.bat
echo echo. >> temp_test.bat
echo echo Ejecutable terminado con código: %errorlevel% >> temp_test.bat
echo pause >> temp_test.bat

echo 🚀 Ejecutando test...
call temp_test.bat

echo.
echo 🧹 Limpiando archivos temporales...
del temp_test.bat >nul 2>&1

echo.
echo 📋 INSTRUCCIONES PARA DIAGNÓSTICO AVANZADO:
echo.
echo 1. Abre el Event Viewer (eventvwr.msc)
echo 2. Ve a Windows Logs > Application
echo 3. Busca errores relacionados con iniciadorbot.exe
echo 4. Si ves errores de Visual C++, instala los runtimes
echo.
echo 🔧 SOLUCIONES POSIBLES:
echo.
echo A) Si falta Visual C++ Runtime:
echo    - Descarga desde: https://aka.ms/vs/17/release/vc_redist.x64.exe
echo    - Descarga desde: https://aka.ms/vs/17/release/vc_redist.x86.exe
echo.
echo B) Si hay problemas de permisos:
echo    - Ejecuta como administrador
echo    - Desactiva temporalmente el antivirus
echo.
echo C) Si hay problemas de dependencias:
echo    - Reconstruye el ejecutable con: npm run build-iniciador
echo.
pause 