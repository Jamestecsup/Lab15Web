@echo off
title Compilar Laboratorio 14
cd /d "%~dp0"
echo Compilando todos los modulos del Laboratorio 14...

set "MVN="
where mvn >nul 2>&1 && set "MVN=mvn"

if not defined MVN if exist "C:\Program Files\JetBrains\IntelliJ IDEA 2025.2.5\plugins\maven\lib\maven3\bin\mvn.cmd" set "MVN=C:\Program Files\JetBrains\IntelliJ IDEA 2025.2.5\plugins\maven\lib\maven3\bin\mvn.cmd"
if not defined MVN if exist "C:\Program Files\JetBrains\IntelliJ IDEA 2026.2.1\plugins\maven-plugin\lib\maven3\bin\mvn.cmd" set "MVN=C:\Program Files\JetBrains\IntelliJ IDEA 2026.2.1\plugins\maven-plugin\lib\maven3\bin\mvn.cmd"
if not defined MVN if exist "%LOCALAPPDATA%\Temp\maven\apache-maven-3.9.9\bin\mvn.cmd" set "MVN=%LOCALAPPDATA%\Temp\maven\apache-maven-3.9.9\bin\mvn.cmd"

if not defined MVN (
    echo No se encontro Maven. Instale Maven o use el incluido en IntelliJ IDEA.
    pause
    exit /b 1
)

call "%MVN%" -f pom.xml clean package -DskipTests
if errorlevel 1 (
    echo La compilacion fallo.
) else (
    echo Compilacion correcta. Los JAR estan en la carpeta target de cada modulo.
)
pause
