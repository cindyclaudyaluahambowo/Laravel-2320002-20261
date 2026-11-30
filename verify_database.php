<?php

require __DIR__ . '/vendor/autoload.php';

$app = require_once __DIR__ . '/bootstrap/app.php';
$app->make(\Illuminate\Contracts\Console\Kernel::class)->bootstrap();

use App\Models\User;

echo "================================================\n";
echo "  Database Verification\n";
echo "  Database: CindyClaudyaAppDB (MySQL)\n";
echo "================================================\n\n";

// Count users
$totalUsers = User::count();
echo "Total Users: $totalUsers\n\n";

// List all users
echo "User List:\n";
echo str_repeat("-", 80) . "\n";
printf("%-5s %-30s %-30s %-15s\n", "ID", "Name", "Email", "No HP");
echo str_repeat("-", 80) . "\n";

$users = User::all(['id', 'name', 'email', 'no_hp']);
foreach ($users as $user) {
    printf("%-5d %-30s %-30s %-15s\n", 
        $user->id, 
        $user->name, 
        $user->email, 
        $user->no_hp ?? '-'
    );
}

echo str_repeat("-", 80) . "\n\n";

// Check tables
echo "Database Tables:\n";
$tables = DB::select('SHOW TABLES');
foreach ($tables as $table) {
    $tableName = array_values((array)$table)[0];
    $count = DB::table($tableName)->count();
    echo "  - $tableName ($count rows)\n";
}

echo "\n================================================\n";
echo "Database verification completed!\n";
echo "================================================\n";
