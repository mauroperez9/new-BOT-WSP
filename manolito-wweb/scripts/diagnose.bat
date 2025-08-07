@echo off
chcp 65001 >nul
echo ========================================
echo 🔍 DIAGNÓSTICO DE EJECUTABLE MANOLITO BOT
echo ========================================
echo.

echo 🔍 Verificando archivo ejecutable...

if not exist "dist\ManolitoBot.exe" (
    echo ❌ No se encontró dist\ManolitoBot.exe
    echo 🔧 Primero ejecuta "install.bat"
    pause
    exit /b 1
)

echo ✅ dist\ManolitoBot.exe encontrado

REM Verificar tamaño
for %%A in ("dist\ManolitoBot.exe") do set size=%%~zA
echo 📏 Tamaño: %size% bytes

if %size% LSS 1000000 (
    echo ⚠️ Archivo muy pequeño - posiblemente corrupto
) else (
    echo ✅ Tamaño correcto
)

echo.
echo 🔍 Verificando permisos de archivo...
icacls "dist\ManolitoBot.exe" | findstr /i "everyone\|users\|administrators" >nul
if %errorlevel% == 0 (
    echo ✅ Permisos correctos
) else (
    echo ⚠️ Problema con permisos
    echo 🔧 Aplicando permisos completos...
    icacls "dist\ManolitoBot.exe" /grant Everyone:F >nul 2>&1
)

echo.
echo 🔍 Verificando integridad del archivo...
certutil -hashfile "dist\ManolitoBot.exe" MD5 | findstr /v "certutil\|MD5" >nul
if %errorlevel% == 0 (
    echo ✅ Archivo no corrupto
) else (
    echo ❌ Archivo posiblemente corrupto
)

echo.
echo 🔍 Verificando dependencias del sistema...

REM Verificar Visual C++ Redistributable
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\VisualStudio\14.0\VC\Runtimes\x64" >nul 2>&1
if %errorlevel% == 0 (
    echo ✅ Visual C++ Redistributable encontrado
) else (
    echo ⚠️ Visual C++ Redistributable no encontrado
    echo 📥 Descarga desde: https://aka.ms/vs/17/release/vc_redist.x64.exe
)

REM Verificar .NET Framework
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\NET Framework Setup\NDP\v4\Full" >nul 2>&1
if %errorlevel% == 0 (
    echo ✅ .NET Framework encontrado
) else (
    echo ⚠️ .NET Framework no encontrado
)

echo.
echo 🔍 Verificando configuración de seguridad...

REM Verificar SmartScreen
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "EnableSmartScreen" | findstr "0x0" >nul
if %errorlevel% == 0 (
    echo ✅ SmartScreen deshabilitado
) else (
    echo ⚠️ SmartScreen puede estar bloqueando el archivo
)

REM Verificar Windows Defender
powershell -Command "Get-MpComputerStatus | Select-Object -ExpandProperty RealTimeProtectionEnabled" | findstr "True" >nul
if %errorlevel% == 0 (
    echo ⚠️ Windows Defender activo - puede estar bloqueando
) else (
    echo ✅ Windows Defender no activo
)

echo.
echo 🧪 Prueba de ejecución directa...

echo 🔄 Intentando ejecutar desde línea de comandos...
echo.
echo 📋 Comando: dist\ManolitoBot.exe
echo.

REM Ejecutar directamente y capturar salida
dist\ManolitoBot.exe 2>&1

echo.
echo 📊 Código de salida: %errorlevel%

if %errorlevel% == 0 (
    echo ✅ Ejecutable se ejecutó correctamente
) else (
    echo ❌ Error al ejecutar (código: %errorlevel%)
    echo.
    echo 🔧 Posibles causas del error %errorlevel%:
    if %errorlevel% == 1 (
        echo - Error de configuración
    ) else if %errorlevel% == 2 (
        echo - Archivo no encontrado
    ) else if %errorlevel% == 3 (
        echo - Error de permisos
    ) else if %errorlevel% == 5 (
        echo - Acceso denegado
    ) else if %errorlevel% == 193 (
        echo - Error de dependencias (Visual C++)
    ) else if %errorlevel% == 14001 (
        echo - Error de dependencias (.NET)
    ) else (
        echo - Error desconocido
    )
)

echo.
echo 🔍 Verificando procesos en ejecución...
tasklist /FI "IMAGENAME eq ManolitoBot.exe" 2>NUL | find /I /N "ManolitoBot.exe">NUL
if "%ERRORLEVEL%"=="0" (
    echo ✅ Proceso del bot está ejecutándose
    echo 📋 Información del proceso:
    tasklist /FI "IMAGENAME eq ManolitoBot.exe" /FO TABLE
) else (
    echo ❌ Proceso del bot no está ejecutándose
)

echo.
echo 📋 Resumen del diagnóstico:
echo.
echo Archivo: ManolitoBot.exe
echo Tamaño: %size% bytes
echo Estado: 
if %errorlevel% == 0 (
    echo ✅ FUNCIONANDO
) else (
    echo ❌ CON PROBLEMAS
)
echo.
echo 💡 Recomendaciones:
echo 1. Si hay errores, ejecuta "REPARAR-EJECUTABLE.bat"
echo 2. Si el proceso no se ejecuta, verifica tu antivirus
echo 3. Si hay problemas de dependencias, instala Visual C++
echo 4. Ejecuta como administrador si hay problemas de permisos
echo.
pause 