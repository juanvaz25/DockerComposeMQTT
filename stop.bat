@echo off
title Detener Proyecto IoT Docker
color 0C

echo.
echo ========================================
echo    DETENIENDO PROYECTO IOT DOCKER
echo ========================================
echo.

REM Verificar si Docker está ejecutándose
docker version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Docker no está ejecutándose
    echo    No hay contenedores que detener
    pause
    exit /b 0
)

echo Docker está ejecutándose...
echo.

REM Cambiar al directorio del proyecto
cd /d "C:\iot-esp32-project"
if errorlevel 1 (
    echo ERROR: No se pudo acceder al directorio del proyecto
    echo    Verifica que existe: C:\docker-iot-project
    pause
    exit /b 1
)

echo Directorio del proyecto: %cd%
echo.

REM Mostrar contenedores activos antes de detener
echo Contenedores activos del proyecto:
docker-compose ps

echo.
echo Deteniendo todos los servicios...

REM Detener y remover contenedores
docker-compose down

if errorlevel 1 (
    echo ERROR: Problemas al detener algunos contenedores
) else (
    echo Todos los servicios han sido detenidos correctamente
)

echo.
echo Verificando que no queden contenedores activos...
docker ps --filter "name=portainer" --filter "name=mysql" --filter "name=mosquitto" --filter "name=nodered" --filter "name=php-apache" --format "table {{.Names}}\t{{.Status}}"

echo.
echo ========================================
echo      PROYECTO IOT DETENIDO
echo ========================================
echo.
echo Para limpiar completamente (incluyendo volúmenes):
echo    docker-compose down -v --remove-orphans
echo.
echo Para iniciar de nuevo:
echo    Iniciar.bat
echo.
pause