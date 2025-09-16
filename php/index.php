<?php
// Configuración de base de datos
$servername = "mysql_db"; // Nombre del servicio en Docker
$username = "iot_user";
$password = "iot_password123";
$dbname = "iot_data";

try {
    $pdo = new PDO("mysql:host=$servername;dbname=$dbname", $username, $password);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch(PDOException $e) {
    die("Error de conexión: " . $e->getMessage());
}

// Obtener los últimos 50 registros
$stmt = $pdo->query("SELECT * FROM sensor_data ORDER BY timestamp DESC LIMIT 50");
$data = $stmt->fetchAll(PDO::FETCH_ASSOC);

// Obtener estadísticas
$stats = $pdo->query("
    SELECT 
        COUNT(*) as total_records,
        AVG(temperature) as avg_temp,
        AVG(humidity) as avg_humidity,
        MAX(timestamp) as last_update
    FROM sensor_data 
    WHERE timestamp >= DATE_SUB(NOW(), INTERVAL 1 DAY)
")->fetch(PDO::FETCH_ASSOC);
?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Monitoreo IoT - ESP32</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 20px;
            background-color: #f4f4f4;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
        }
        .header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px;
            border-radius: 10px;
            text-align: center;
            margin-bottom: 20px;
        }
        .stats {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        .stat-card {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            text-align: center;
        }
        .stat-value {
            font-size: 2em;
            font-weight: bold;
            color: #667eea;
        }
        .data-table {
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th {
            background-color: #667eea;
            color: white;
        }
        .refresh-btn {
            background: #667eea;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
            margin: 20px 0;
        }
        .refresh-btn:hover {
            background: #5a6fd8;
        }
    </style>
    <script>
        function refreshData() {
            location.reload();
        }
        
        // Auto-refresh cada 30 segundos
        setInterval(refreshData, 30000);
    </script>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🌡️ Monitor IoT - ESP32</h1>
            <p>Sistema de monitoreo en tiempo real</p>
        </div>

        <div class="stats">
            <div class="stat-card">
                <h3>Total de Registros (24h)</h3>
                <div class="stat-value"><?= $stats['total_records'] ?? 0 ?></div>
            </div>
            <div class="stat-card">
                <h3>Temperatura Promedio</h3>
                <div class="stat-value"><?= number_format($stats['avg_temp'] ?? 0, 1) ?>°C</div>
            </div>
            <div class="stat-card">
                <h3>Humedad Promedio</h3>
                <div class="stat-value"><?= number_format($stats['avg_humidity'] ?? 0, 1) ?>%</div>
            </div>
            <div class="stat-card">
                <h3>Última Actualización</h3>
                <div class="stat-value" style="font-size: 1.2em;">
                    <?= $stats['last_update'] ? date('H:i:s', strtotime($stats['last_update'])) : 'N/A' ?>
                </div>
            </div>
        </div>

        <button class="refresh-btn" onclick="refreshData()">🔄 Actualizar Datos</button>

        <div class="data-table">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Dispositivo</th>
                        <th>Temperatura (°C)</th>
                        <th>Humedad (%)</th>
                        <th>Fecha/Hora</th>
                    </tr>
                </thead>
                <tbody>
                    <?php foreach ($data as $row): ?>
                    <tr>
                        <td><?= htmlspecialchars($row['id']) ?></td>
                        <td><?= htmlspecialchars($row['device_id']) ?></td>
                        <td><?= number_format($row['temperature'], 1) ?></td>
                        <td><?= number_format($row['humidity'], 1) ?></td>
                        <td><?= date('d/m/Y H:i:s', strtotime($row['timestamp'])) ?></td>
                    </tr>
                    <?php endforeach; ?>
                    
                    <?php if (empty($data)): ?>
                    <tr>
                        <td colspan="5" style="text-align: center; padding: 40px;">
                            No hay datos disponibles. Verifica que tu ESP32 esté enviando datos.
                        </td>
                    </tr>
                    <?php endif; ?>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>