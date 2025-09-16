@echo off
echo ==========================================
echo   Configurando Proyecto IoT ESP32
echo ==========================================

:: Crear estructura de directorios
echo Creando directorios...
mkdir mosquitto\config 2>nul
mkdir mosquitto\data 2>nul
mkdir mosquitto\log 2>nul
mkdir mysql\init 2>nul
mkdir php 2>nul

:: Crear archivo de configuración de Mosquitto
echo Creando configuracion de Mosquitto...
(
echo # Mosquitto Configuration File
echo.
echo # Puerto para MQTT
echo listener 1883 0.0.0.0
echo protocol mqtt
echo.
echo # Puerto para WebSockets
echo listener 9001 0.0.0.0
echo protocol websockets
echo.
echo # Permitir conexiones anonimas
echo allow_anonymous true
echo.
echo # Archivos de log
echo log_dest file /mosquitto/log/mosquitto.log
echo log_type error
echo log_type warning
echo log_type notice
echo log_type information
echo.
echo # Persistencia de mensajes
echo persistence true
echo persistence_location /mosquitto/data/
echo.
echo # Configuracion de red
echo max_connections 1000
echo max_inflight_messages 100
) > mosquitto\config\mosquitto.conf

:: Crear script de inicialización de MySQL
echo Creando script de MySQL...
(
echo CREATE DATABASE IF NOT EXISTS iot_data;
echo USE iot_data;
echo.
echo CREATE TABLE IF NOT EXISTS sensor_data ^(
echo     id INT AUTO_INCREMENT PRIMARY KEY,
echo     device_id VARCHAR^(50^) NOT NULL,
echo     temperature DECIMAL^(5,2^),
echo     humidity DECIMAL^(5,2^),
echo     timestamp DATETIME DEFAULT CURRENT_TIMESTAMP,
echo     INDEX idx_device_timestamp ^(device_id, timestamp^)
echo ^);
echo.
echo CREATE TABLE IF NOT EXISTS device_config ^(
echo     id INT AUTO_INCREMENT PRIMARY KEY,
echo     device_id VARCHAR^(50^) NOT NULL UNIQUE,
echo     name VARCHAR^(100^),
echo     location VARCHAR^(100^),
echo     active BOOLEAN DEFAULT TRUE,
echo     created_at DATETIME DEFAULT CURRENT_TIMESTAMP
echo ^);
echo.
echo INSERT INTO device_config ^(device_id, name, location^) VALUES 
echo ^('ESP32_001', 'Sensor Principal', 'Sala de estar'^);
) > mysql\init\init.sql

echo.
echo ==========================================
echo   Configuracion completada!
echo ==========================================
echo.
echo Pasos siguientes:
echo 1. Copia el archivo index.php al directorio php/
echo 2. Ejecuta: docker-compose up -d
echo 3. Espera unos minutos para que se inicien todos los servicios
echo.
echo URLs de acceso:
echo - Portainer: http://localhost:9000
echo - Node-RED: http://localhost:1880
echo - Pagina PHP: http://localhost:8080
echo - MQTT Broker: localhost:1883
echo.
echo Tu IP local: 192.168.1.116
echo.
pause