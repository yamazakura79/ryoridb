<?php
declare(strict_types=1);

$localCfg = '/etc/webapps-db.php';
$creds = is_readable($localCfg) ? ((require $localCfg)['ryoridb'] ?? []) : [];

$dbHost = $creds['host'] ?? '127.0.0.1';
$dbName = $creds['name'] ?? 'ryoridb';
$dbUser = $creds['user'] ?? 'ryori_app';
$dbPass = $creds['pass'] ?? '';
$dbPort = (int)($creds['port'] ?? 3306);

try {
    $pdo = new PDO(
        "mysql:host={$dbHost};port={$dbPort};dbname={$dbName};charset=utf8mb4",
        $dbUser,
        $dbPass,
        [
            PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        ]
    );
} catch (PDOException $e) {
    die("Database connection failed: " . htmlspecialchars($e->getMessage()));
}

