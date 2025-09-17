# 🌡️ Sistema IoT ESP32 con Docker

Sistema completo de monitoreo IoT que recolecta datos de sensores ESP32 y los visualiza en tiempo real usando Docker, MQTT, Node-RED, MySQL y PHP.

## 📋 Características

- 📡 **ESP32** envía datos por MQTT
- 🐳 **Docker Compose** para todos los servicios
- 📊 **Node-RED** para procesamiento de datos
- 🗃️ **MySQL** para almacenamiento
- 🌐 **PHP** para visualización web
- 🔧 **Portainer** para administración
- 📱 **Responsive Web UI** con auto-refresh

## 🛠️ Servicios incluidos

| Servicio | Puerto | URL | Descripción |
|----------|--------|-----|-------------|
| **Node-RED** | 1880 | http://localhost:1880 | Editor de flujos visual |
| **Página Web** | 8080 | http://localhost:8080 | Dashboard de datos |
| **Portainer** | 9000 | http://localhost:9000 | Admin de contenedores |
| **MQTT Broker** | 1883 | localhost:1883 | Broker Mosquitto |
| **MySQL** | 3306 | localhost:3306 | Base de datos |

## 🚀 Instalación rápida

### Prerrequisitos
- ✅ Docker Desktop instalado y ejecutándose
- ✅ ESP32 con sensores (DHT22 recomendado)
- ✅ Arduino IDE configurado

### 1. Clonar y preparar archivos

```bash
# Crear directorio del proyecto
mkdir iot-esp32-project
cd iot-esp32-project

# Crear estructura de carpetas
mkdir mosquitto\config mosquitto\data mosquitto\log
mkdir mysql\init
mkdir php
```

### 2. Archivos de configuración

Crear los siguientes archivos (ver contenido completo en el repositorio):

```
iot-esp32-project/
├── docker-compose.yml
├── Dockerfile
├── setup.bat
├── mosquitto/config/mosquitto.conf
├── mysql/init/init.sql
└── php/index.php
```

### 3. Ejecutar el proyecto

```bash
# Levantar todos los servicios
docker-compose up -d

# Verificar que estén corriendo
docker-compose ps
```
O ejecutar el "start.bat"

### 4. Importar flujo Node-RED

1. Ve a http://localhost:1880
2. Menú (☰) → Import
3. Pega el contenido de `flows.json`
4. Configura credenciales MySQL:
   - User: `iot_user`
   - Password: `iot_password123`
5. Deploy

## 📱 Configuración del ESP32

### Librerías necesarias
```cpp
#include <WiFi.h>
#include <PubSubClient.h>
#include <ArduinoJson.h>
#include <DHT.h>
```

## 🔧 Personalización para tu entorno

### ⚠️ IMPORTANTE: Cambios obligatorios

#### 1. Obtener tu IP local
```bash
# Windows
ipconfig

# Buscar "Adaptador de LAN inalámbrica Wi-Fi:"
# Anota tu "Dirección IPv4": ej. 192.168.1.100
```

#### 2. Actualizar código ESP32
```cpp
// ⚠️ CAMBIAR ESTOS VALORES:
const char* ssid = "TU_NOMBRE_WIFI";        // 📶 Tu red WiFi
const char* password = "TU_PASSWORD_WIFI";  // 🔐 Tu contraseña WiFi  
const char* mqtt_server = "192.168.1.100";  // 🖥️ TU IP local aquí
```

#### 3. Si cambias de red WiFi
Solo necesitas cambiar en el ESP32:
- `ssid` → nuevo nombre de WiFi
- `password` → nueva contraseña
- `mqtt_server` → tu nueva IP local

**Docker no necesita cambios** ✅

## 📊 Estructura de datos

### Tópico MQTT
- **Tópico**: `esp32/data`
- **Formato**: JSON
```json
{
  "device_id": "ESP32_001",
  "temperature": 25.4,
  "humidity": 60.2
}
```
## 🛠️ Comandos útiles

```bash
# Ver logs de un servicio
docker-compose logs nodered
docker-compose logs mysql

# Reiniciar servicios
docker-compose restart

# Detener todo
docker-compose down

# Ver estado de contenedores
docker-compose ps

# Acceder a MySQL
docker exec -it mysql_db mysql -u iot_user -piot_password123

# Ver datos en tiempo real
docker exec -it mysql_db mysql -u iot_user -piot_password123 -e "SELECT * FROM iot_data.sensor_data ORDER BY timestamp DESC LIMIT 10;"
```
Si ejecuta "logs.bat" podra ver informacion adicional de cada contenedor.

## 📈 Expansiones posibles

- 🔔 **Alertas** por Telegram/WhatsApp
- 📊 **Gráficos históricos** con Chart.js
- 🌡️ **Múltiples sensores** (presión, luz, etc.)
- 🏠 **Múltiples ESP32** en diferentes ubicaciones
- 🔐 **Autenticación** en la web
- 📱 **App móvil** con React Native
- 🤖 **Machine Learning** para predicciones

## 👨‍💻 Autores

Desarrollado por Juan Vazquez, Marco Gonzales, Maximiliano Arrieta, Luca Fanjul y Pedro Herrera

---
