# ================================================================
# Script: Setup Database SQL Server untuk Cindy Claudya App
# Author: 2320002 - Cindy Claudya Luahambowo
# Purpose: Eksekusi SQL scripts untuk membuat database dan tabel
# ================================================================

Write-Host "=================================================" -ForegroundColor Cyan
Write-Host "  Setup Database - Cindy Claudya App" -ForegroundColor Cyan
Write-Host "  Modul 12 - Laravel API dengan SQL Server" -ForegroundColor Cyan
Write-Host "=================================================" -ForegroundColor Cyan
Write-Host ""

# Konfigurasi SQL Server
$ServerInstance = "localhost"  # Ubah sesuai server SQL Anda
$Username = "sa"               # Ubah sesuai username SQL Anda
$Password = ""                 # Ubah sesuai password SQL Anda
$Database = "CindyClaudyaAppDB"

Write-Host "Konfigurasi SQL Server:" -ForegroundColor Yellow
Write-Host "  Server: $ServerInstance" -ForegroundColor White
Write-Host "  Database: $Database" -ForegroundColor White
Write-Host "  Username: $Username" -ForegroundColor White
Write-Host ""

# Path ke SQL files
$SqlPath = Join-Path $PSScriptRoot "database\sql"
$CreateDbFile = Join-Path $SqlPath "create_database.sql"
$CreateTablesFile = Join-Path $SqlPath "create_tables.sql"
$InsertDataFile = Join-Path $SqlPath "insert_sample_data.sql"

# Function untuk execute SQL file
function Execute-SqlFile {
    param(
        [string]$FilePath,
        [string]$Description,
        [string]$TargetDatabase = "master"
    )
    
    Write-Host "→ $Description" -ForegroundColor Cyan
    
    if (-not (Test-Path $FilePath)) {
        Write-Host "  ✗ File tidak ditemukan: $FilePath" -ForegroundColor Red
        return $false
    }
    
    try {
        if ($Password -eq "") {
            # Windows Authentication
            sqlcmd -S $ServerInstance -d $TargetDatabase -i $FilePath -b
        } else {
            # SQL Authentication
            sqlcmd -S $ServerInstance -U $Username -P $Password -d $TargetDatabase -i $FilePath -b
        }
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host "  ✓ Berhasil" -ForegroundColor Green
            return $true
        } else {
            Write-Host "  ✗ Gagal (Exit Code: $LASTEXITCODE)" -ForegroundColor Red
            return $false
        }
    } catch {
        Write-Host "  ✗ Error: $($_.Exception.Message)" -ForegroundColor Red
        return $false
    }
    
    Write-Host ""
}

# Cek apakah sqlcmd tersedia
Write-Host "Memeriksa sqlcmd..." -ForegroundColor Yellow
$sqlcmdCheck = Get-Command sqlcmd -ErrorAction SilentlyContinue

if (-not $sqlcmdCheck) {
    Write-Host "✗ sqlcmd tidak ditemukan!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Silakan install SQL Server Command Line Utilities:" -ForegroundColor Yellow
    Write-Host "https://docs.microsoft.com/en-us/sql/tools/sqlcmd-utility" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Atau gunakan SQL Server Management Studio (SSMS) untuk execute SQL scripts secara manual." -ForegroundColor Yellow
    Write-Host ""
    
    # Tampilkan lokasi file SQL
    Write-Host "Lokasi SQL Scripts:" -ForegroundColor Cyan
    Write-Host "1. $CreateDbFile" -ForegroundColor White
    Write-Host "2. $CreateTablesFile" -ForegroundColor White
    Write-Host "3. $InsertDataFile" -ForegroundColor White
    
    exit 1
}

Write-Host "✓ sqlcmd ditemukan" -ForegroundColor Green
Write-Host ""

# Execute SQL scripts
Write-Host "=================================================" -ForegroundColor Cyan
Write-Host "Memulai setup database..." -ForegroundColor Cyan
Write-Host "=================================================" -ForegroundColor Cyan
Write-Host ""

# Step 1: Create Database
$step1 = Execute-SqlFile -FilePath $CreateDbFile -Description "Step 1: Membuat Database" -TargetDatabase "master"

if (-not $step1) {
    Write-Host ""
    Write-Host "✗ Gagal membuat database. Proses dihentikan." -ForegroundColor Red
    exit 1
}

Write-Host ""

# Step 2: Create Tables
$step2 = Execute-SqlFile -FilePath $CreateTablesFile -Description "Step 2: Membuat Tabel" -TargetDatabase $Database

if (-not $step2) {
    Write-Host ""
    Write-Host "✗ Gagal membuat tabel. Proses dihentikan." -ForegroundColor Red
    exit 1
}

Write-Host ""

# Step 3: Insert Sample Data
$step3 = Execute-SqlFile -FilePath $InsertDataFile -Description "Step 3: Memasukkan Sample Data" -TargetDatabase $Database

Write-Host ""
Write-Host "=================================================" -ForegroundColor Cyan
Write-Host "Setup Database Selesai!" -ForegroundColor Green
Write-Host "=================================================" -ForegroundColor Cyan
Write-Host ""

if ($step3) {
    Write-Host "Database: $Database" -ForegroundColor White
    Write-Host "Total Tabel: 10" -ForegroundColor White
    Write-Host "Sample Users: 3" -ForegroundColor White
    Write-Host ""
    Write-Host "Login Credentials untuk Testing:" -ForegroundColor Yellow
    Write-Host "  Email: cindy@test.com | Password: password" -ForegroundColor Cyan
    Write-Host "  Email: admin@test.com | Password: password" -ForegroundColor Cyan
    Write-Host "  Email: test@test.com  | Password: password" -ForegroundColor Cyan
    Write-Host ""
}

Write-Host "Next Step:" -ForegroundColor Yellow
Write-Host "1. Update .env file dengan kredensial SQL Server" -ForegroundColor White
Write-Host "2. Run: php artisan config:clear" -ForegroundColor White
Write-Host "3. Run: php artisan serve --host=0.0.0.0 --port=8000" -ForegroundColor White
Write-Host ""
Write-Host "=================================================" -ForegroundColor Cyan
