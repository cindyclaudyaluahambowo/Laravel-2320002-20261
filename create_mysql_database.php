<?php

// Script untuk membuat database MySQL
// Jalankan dengan: php create_mysql_database.php

$host = '127.0.0.1';
$port = 3306;
$username = 'root';
$password = '';
$database = 'CindyClaudyaAppDB';

echo "================================================\n";
echo "  Create MySQL Database\n";
echo "  Database: $database\n";
echo "================================================\n\n";

try {
    // Connect ke MySQL tanpa database
    $dsn = "mysql:host=$host;port=$port;charset=utf8mb4";
    $pdo = new PDO($dsn, $username, $password);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    
    echo "✓ Connected to MySQL server\n\n";
    
    // Cek apakah database sudah ada
    $stmt = $pdo->query("SHOW DATABASES LIKE '$database'");
    $exists = $stmt->rowCount() > 0;
    
    if ($exists) {
        echo "⚠ Database '$database' sudah ada\n";
        echo "  Melewati pembuatan database...\n\n";
    } else {
        // Buat database
        $sql = "CREATE DATABASE `$database` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci";
        $pdo->exec($sql);
        echo "✓ Database '$database' berhasil dibuat\n\n";
    }
    
    // Test koneksi ke database yang baru dibuat
    $dsn2 = "mysql:host=$host;port=$port;dbname=$database;charset=utf8mb4";
    $pdo2 = new PDO($dsn2, $username, $password);
    echo "✓ Successfully connected to database '$database'\n\n";
    
    echo "================================================\n";
    echo "Database ready!\n";
    echo "================================================\n\n";
    echo "Next steps:\n";
    echo "1. Run: php artisan migrate\n";
    echo "2. Run: php artisan db:seed (opsional)\n\n";
    
} catch (PDOException $e) {
    echo "✗ ERROR: " . $e->getMessage() . "\n\n";
    echo "Troubleshooting:\n";
    echo "1. Pastikan WAMP MySQL service sudah running\n";
    echo "2. Pastikan kredensial benar (username: root, password: kosong)\n";
    echo "3. Cek WAMP icon - harus hijau (online)\n\n";
    exit(1);
}
