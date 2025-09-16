@echo off
title Iniciar Proyecto IoT Docker
color 0A

echo.
echo ========================================
echo    INICIANDO PROYECTO IOT DOCKER
echo ========================================
echo.

REM Verificar si Docker está ejecutándose
docker version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Docker no está ejecutándose
    echo    Por favor inicia Docker Desktop y intenta de nuevo
    pause
    exit /b 1
)

echo Docker está ejecutándose...
echo.

REM Cambiar al directorio del proyecto
cd /d "C:\iot-esp32-project"
if errorlevel 1 (
    echo ERROR: No se pudo acceder al directorio del proyecto
    echo    Verifica que existe: C:\iot-esp32-project
    pause
    exit /b 1
)

echo Directorio del proyecto: %cd%
echo.

REM Detener contenedores existentes (si los hay)
echo Deteniendo contenedores existentes...
docker-compose down >nul 2>&1

REM Iniciar todos los servicios
echo Iniciando servicios Docker...
echo    - Portainer (Gestión contenedores)
echo    - MySQL (Base de datos)
echo    - Mosquitto MQTT (Broker mensajes)
echo    - Node-RED (Procesamiento datos)
echo    - PHP-Apache (Dashboard web)
echo.

docker-compose up -d

if errorlevel 1 (
    echo ERROR: No se pudieron iniciar los contenedores
    echo    Revisa la configuración en docker-compose.yml
    pause
    exit /b 1
)

echo.
echo Esperando que los servicios se inicialicen...
timeout /t 5 >nul

REM Verificar estado de contenedores
echo.
echo Estado de los contenedores:
docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"

echo.
echo ========================================
echo        SERVICIOS DISPONIBLES
echo ========================================
echo.
echo Dashboard Web:     http://localhost:8080
echo Node-RED:          http://localhost:1880
echo Portainer:         http://localhost:9000
echo API REST:          http://localhost:8080/api.php
echo MySQL:             localhost:3306
echo MQTT Broker:       localhost:1883
echo.
echo ========================================
echo     PROYECTO IOT INICIADO CORRECTAMENTE
echo ========================================
echo.

REM Abrir el dashboard automáticamente
set /p open="Abrir dashboard en el navegador? (S/N): "
if /i "%open%"=="S" (
    start http://localhost:8080
)

pause