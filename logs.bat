@echo off
title Ver Logs Proyecto IoT
color 0E

echo.
echo ========================================
echo       LOGS PROYECTO IOT DOCKER
echo ========================================
echo.

cd /d "C:\iot-esp32-project"

echo Selecciona el servicio para ver logs:
echo.
echo 1. Todos los servicios
echo 2. Node-RED
echo 3. MySQL
echo 4. Mosquitto MQTT
echo 5. PHP-Apache
echo 6. Portainer
echo.

set /p choice="Ingresa tu op (1-6): "

if "%choice%"=="1" (
    echo Mostrando logs de todos los servicios...
    docker-compose logs -f
) else if "%choice%"=="2" (
    echo Mostrando logs de Node-RED...
    docker logs -f node_red
) else if "%choice%"=="3" (
    echo Mostrando logs de MySQL...
    docker logs -f mysql_db
) else if "%choice%"=="4" (
    echo Mostrando logs de Mosquitto...
    docker logs -f mosquitto
) else if "%choice%"=="5" (
    echo Mostrando logs de PHP-Apache...
    docker logs -f php_web
) else if "%choice%"=="6" (
    echo Mostrando logs de Portainer...
    docker logs -f portainer
) else (
    echo Opción inválida
    pause
    exit /b 1
)