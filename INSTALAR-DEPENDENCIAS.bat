@echo off
chcp 65001 >nul
echo ========================================
echo 🔧 INSTALAR DEPENDENCIAS DEL SISTEMA
echo ========================================
echo.

REM Navegar al directorio del proyecto
cd /d "%~dp0manolito-wweb"

echo 🔍 Verificando Visual C++ Runtime...

reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\VisualStudio\14.0\VC\Runtimes\x64" >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Visual C++ 2015-2022 (x64) ya está instalado
) else (
    echo ❌ Visual C++ 2015-2022 (x64) NO encontrado
    echo 📥 Descargando Visual C++ 2015-2022 (x64)...
    
    REM Crear directorio temporal
    if not exist "temp" mkdir temp
    cd temp
    
    echo 🔄 Descargando desde Microsoft...
    powershell -Command "& {Invoke-WebRequest -Uri 'https://aka.ms/vs/17/release/vc_redist.x64.exe' -OutFile 'vc_redist.x64.exe'}"
    
    if exist "vc_redist.x64.exe" (
        echo ✅ Descarga completada
        echo 🔧 Instalando Visual C++ 2015-2022 (x64)...
        vc_redist.x64.exe /quiet /norestart
        
        if %errorlevel% equ 0 (
            echo ✅ Visual C++ 2015-2022 (x64) instalado correctamente
        ) else (
            echo ❌ Error al instalar Visual C++ 2015-2022 (x64)
        )
    ) else (
        echo ❌ Error al descargar Visual C++ 2015-2022 (x64)
    )
    
    cd ..
)

reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\VisualStudio\14.0\VC\Runtimes\x86" >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Visual C++ 2015-2022 (x86) ya está instalado
) else (
    echo ❌ Visual C++ 2015-2022 (x86) NO encontrado
    echo 📥 Descargando Visual C++ 2015-2022 (x86)...
    
    if not exist "temp" mkdir temp
    cd temp
    
    echo 🔄 Descargando desde Microsoft...
    powershell -Command "& {Invoke-WebRequest -Uri 'https://aka.ms/vs/17/release/vc_redist.x86.exe' -OutFile 'vc_redist.x86.exe'}"
    
    if exist "vc_redist.x86.exe" (
        echo ✅ Descarga completada
        echo 🔧 Instalando Visual C++ 2015-2022 (x86)...
        vc_redist.x86.exe /quiet /norestart
        
        if %errorlevel% equ 0 (
            echo ✅ Visual C++ 2015-2022 (x86) instalado correctamente
        ) else (
            echo ❌ Error al instalar Visual C++ 2015-2022 (x86)
        )
    ) else (
        echo ❌ Error al descargar Visual C++ 2015-2022 (x86)
    )
    
    cd ..
)

echo.
echo 🔍 Verificando .NET Framework...
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\NET Framework Setup\NDP\v4\Full" >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ .NET Framework 4.x instalado
) else (
    echo ⚠️  .NET Framework 4.x NO encontrado
    echo 📥 Puedes descargarlo desde: https://dotnet.microsoft.com/download
)

echo.
echo 🧹 Limpiando archivos temporales...
if exist "temp" (
    rmdir /s /q temp
    echo ✅ Archivos temporales eliminados
)

echo.
echo 🎉 ¡Instalación de dependencias completada!
echo.
echo 📋 Próximos pasos:
echo 1. Reinicia tu computadora si instalaste Visual C++
echo 2. Ejecuta "manolito-wweb\scripts\diagnose-exe.bat" para verificar
echo 3. Prueba ejecutar el iniciadorbot.exe
echo.
echo 🔧 Si aún hay problemas:
echo - Ejecuta el ejecutable como administrador
echo - Desactiva temporalmente el antivirus
echo - Verifica que Windows esté actualizado
echo.
pause 