#include <WiFi.h>
#include <PubSubClient.h>
#include <ArduinoJson.h>

#define LED_BUILTIN 2
#define AJUSTAR_LED(estado) digitalWrite(LED_BUILTIN, estado)

static bool estado_led = 0;

/*
const char* ssid = "TP-Link_4676";
const char* password = "97297055";
const char* mqtt_server = "192.168.1.116"; // IP Casa
*/

const char* ssid = "Alumnos";
const char* password = "";
const char* mqtt_server = "172.23.1.56"; // IP Ites

WiFiClient espClient;
PubSubClient client(espClient);

void setup() {
    Serial.begin(115200);
    WiFi.begin(ssid, password);
    pinMode(LED_BUILTIN, OUTPUT);

    while (WiFi.status() != WL_CONNECTED) {
        delay(500);
        Serial.print(".");
    }
    
    client.setServer(mqtt_server, 1883);
    Serial.println("ESP32 conectado!");
}

void loop() {
    if (!client.connected()) {
        reconnect();
    }
    client.loop();
    
    Blink();
    datosESP();
    
}

void reconnect() {
    while (!client.connected()) {
        if (client.connect("ESP32Client")) {
            Serial.println("MQTT conectado");
        } else {
            delay(5000);
        }
    }
}

void Blink(){
    
  static unsigned long millis_ant = 0;
    // Control del LED sin bloquear el programa
  if(millis() - millis_ant < 500) return;
  
  millis_ant = millis();
  estado_led = !estado_led;
  AJUSTAR_LED(estado_led);
  
  // Debug opcional
  Serial.print("LED: ");
  Serial.println(estado_led ? "ON" : "OFF");
}

void datosESP(){
    // Simular datos de sensores
    StaticJsonDocument<200> doc;
    doc["device_id"] = "ESP32_001";
    doc["temperature"] = random(200, 350) / 10.0;
    doc["humidity"] = random(300, 800) / 10.0;
    
    String payload;
    serializeJson(doc, payload);
    
    client.publish("esp32/data", payload.c_str());
    delay(10000); // Enviar cada 10 segundos
}