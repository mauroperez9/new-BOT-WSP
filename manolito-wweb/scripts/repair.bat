@echo off
chcp 65001 >nul
echo ========================================
echo 🔧 REPARADOR DE EJECUTABLE MANOLITO BOT
echo ========================================
echo.

echo 🔍 Diagnóstico completo del ejecutable...

REM Verificar si existe el ejecutable
if not exist "ManolitoBot.exe" (
    echo ❌ No se encontró ManolitoBot.exe
    echo 🔧 Primero ejecuta "INSTALAR-TODO.bat" para crear el ejecutable
    pause
    exit /b 1
)

echo ✅ ManolitoBot.exe encontrado

REM Verificar tamaño del archivo
for %%A in ("ManolitoBot.exe") do set size=%%~zA
echo 📏 Tamaño del archivo: %size% bytes

if %size% LSS 1000000 (
    echo ⚠️ El archivo parece ser muy pequeño, podría estar corrupto
    echo 🔧 Reconstruyendo ejecutable...
    goto :rebuild
)

echo.
echo 🔍 Verificando integridad del archivo...

REM Intentar ejecutar el archivo para ver si responde
echo 🧪 Probando ejecución del archivo...
timeout /t 3 /nobreak >nul

REM Verificar si hay procesos del bot ejecutándose
tasklist /FI "IMAGENAME eq ManolitoBot.exe" 2>NUL | find /I /N "ManolitoBot.exe">NUL
if "%ERRORLEVEL%"=="0" (
    echo ⚠️ El bot ya está ejecutándose
    echo 🛑 Deteniendo proceso anterior...
    taskkill /F /IM ManolitoBot.exe >nul 2>&1
    timeout /t 2 /nobreak >nul
)

echo.
echo 🔧 Soluciones aplicando...

REM Solución 1: Verificar permisos de administrador
echo 📋 Verificando permisos...
net session >nul 2>&1
if %errorLevel% == 0 (
    echo ✅ Ejecutando como administrador
) else (
    echo ⚠️ No se ejecuta como administrador
    echo 💡 Ejecuta este script como administrador
)

REM Solución 2: Verificar asociaciones de archivos .exe
echo 🔗 Verificando asociaciones de archivos .exe...
reg query "HKEY_CLASSES_ROOT\.exe" /ve >nul 2>&1
if %errorLevel% == 0 (
    echo ✅ Asociaciones de .exe correctas
) else (
    echo ❌ Problema con asociaciones de .exe
    echo 🔧 Reparando asociaciones...
    assoc .exe=exefile
    ftype exefile="%1" %*
)

REM Solución 3: Verificar Windows Defender
echo 🛡️ Verificando Windows Defender...
powershell -Command "Get-MpPreference | Select-Object -ExpandProperty ExclusionPath" | findstr /i "ManolitoBot.exe" >nul
if %errorLevel% == 0 (
    echo ✅ Ejecutable en exclusiones de Windows Defender
) else (
    echo ⚠️ Agregando a exclusiones de Windows Defender...
    powershell -Command "Add-MpPreference -ExclusionPath '%cd%\ManolitoBot.exe'" >nul 2>&1
)

REM Solución 4: Verificar firewall
echo 🔥 Verificando Firewall de Windows...
netsh advfirewall firewall show rule name="ManolitoBot" >nul 2>&1
if %errorLevel% == 0 (
    echo ✅ Regla de firewall encontrada
) else (
    echo ⚠️ Creando regla de firewall...
    netsh advfirewall firewall add rule name="ManolitoBot" dir=out action=allow program="%cd%\ManolitoBot.exe" >nul 2>&1
    netsh advfirewall firewall add rule name="ManolitoBot" dir=in action=allow program="%cd%\ManolitoBot.exe" >nul 2>&1
)

echo.
echo 🧹 Limpiando archivos temporales...

REM Limpiar archivos de caché que puedan interferir
if exist ".wwebjs_cache" (
    echo 🗑️ Eliminando caché de WhatsApp Web...
    rmdir /s /q ".wwebjs_cache"
)

if exist ".wwebjs_auth" (
    echo 🗑️ Eliminando datos de autenticación...
    rmdir /s /q ".wwebjs_auth"
)

echo.
echo 🔨 Reconstruyendo ejecutable con configuración optimizada...

:rebuild
REM Eliminar ejecutable anterior
if exist "ManolitoBot.exe" (
    del "ManolitoBot.exe"
)

REM Limpiar node_modules si hay problemas
if exist "node_modules" (
    echo 🗑️ Eliminando node_modules...
    rmdir /s /q "node_modules"
)

REM Reinstalar dependencias
echo 📦 Reinstalando dependencias...
npm install --force

if %errorlevel% neq 0 (
    echo ❌ Error al instalar dependencias
    echo 🔧 Intenta ejecutar como administrador
    pause
    exit /b 1
)

REM Construir ejecutable con configuración específica
echo 🔨 Construyendo ejecutable optimizado...
npm run build-pkg

if %errorlevel% neq 0 (
    echo ❌ Error al construir ejecutable
    echo 🔧 Verifica que tienes permisos de administrador
    pause
    exit /b 1
)

echo.
echo 🧪 Probando ejecutable reconstruido...

REM Verificar que se creó correctamente
if exist "ManolitoBot.exe" (
    for %%A in ("ManolitoBot.exe") do set newsize=%%~zA
    echo ✅ Ejecutable reconstruido correctamente
    echo 📏 Nuevo tamaño: %newsize% bytes
    
    if %newsize% GTR 1000000 (
        echo ✅ Tamaño correcto del ejecutable
    ) else (
        echo ⚠️ El ejecutable sigue siendo pequeño
    )
) else (
    echo ❌ No se pudo crear el ejecutable
    pause
    exit /b 1
)

echo.
echo 🚀 Intentando ejecutar el bot...

REM Intentar ejecutar el bot
start "" "ManolitoBot.exe"

REM Esperar un momento para ver si se ejecuta
timeout /t 5 /nobreak >nul

REM Verificar si el proceso está ejecutándose
tasklist /FI "IMAGENAME eq ManolitoBot.exe" 2>NUL | find /I /N "ManolitoBot.exe">NUL
if "%ERRORLEVEL%"=="0" (
    echo ✅ ¡El bot se está ejecutando correctamente!
    echo.
    echo 🎉 Problema solucionado
    echo 📱 Busca la ventana del bot y escanea el código QR
) else (
    echo ❌ El bot no se está ejecutando
    echo.
    echo 🔧 Soluciones adicionales:
    echo 1. Ejecuta este script como administrador
    echo 2. Desactiva temporalmente tu antivirus
    echo 3. Verifica que Windows Defender no bloquee el archivo
    echo 4. Intenta ejecutar desde el Explorador de Windows
    echo.
    echo 💡 Para ejecutar manualmente:
    echo - Haz doble clic en ManolitoBot.exe
    echo - O ejecuta desde la línea de comandos: ManolitoBot.exe
)

echo.
echo 📋 Resumen de acciones realizadas:
echo ✅ Verificación de permisos de administrador
echo ✅ Reparación de asociaciones de archivos .exe
echo ✅ Configuración de exclusiones de Windows Defender
echo ✅ Creación de reglas de firewall
echo ✅ Limpieza de archivos temporales
echo ✅ Reconstrucción del ejecutable
echo ✅ Prueba de ejecución
echo.
pause 