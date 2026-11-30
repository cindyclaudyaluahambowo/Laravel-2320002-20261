# ================================================================
# Script: Install SQL Server Driver untuk WAMP PHP 8.3
# Author: 2320002 - Cindy Claudya Luahambowo
# ================================================================

Write-Host "=================================================" -ForegroundColor Cyan
Write-Host "  Install SQL Server Driver untuk WAMP PHP 8.3" -ForegroundColor Cyan
Write-Host "=================================================" -ForegroundColor Cyan
Write-Host ""

# Konfigurasi
$phpVersion = "8.3"
$phpDir = "C:\wamp\bin\php\php8.3"
$phpExtDir = Join-Path $phpDir "ext"
$phpIniPath = Join-Path $phpDir "php.ini"

Write-Host "PHP Directory: $phpDir" -ForegroundColor Yellow
Write-Host "PHP Extensions Directory: $phpExtDir" -ForegroundColor Yellow
Write-Host "PHP INI Path: $phpIniPath" -ForegroundColor Yellow
Write-Host ""

# Cek apakah directory ada
if (-not (Test-Path $phpDir)) {
    Write-Host "ERROR: PHP directory tidak ditemukan: $phpDir" -ForegroundColor Red
    Write-Host "Pastikan path WAMP Anda benar!" -ForegroundColor Yellow
    exit 1
}

# Download URL untuk PHP 8.3 TS (Thread Safe) x64 - Latest version
$downloadUrl = "https://github.com/microsoft/msphpsql/releases/download/v5.11.1/Windows-8.3.zip"
$tempZip = Join-Path $env:TEMP "sqlsrv_php83_wamp.zip"
$tempExtract = Join-Path $env:TEMP "sqlsrv_extract_wamp"

Write-Host "Downloading SQL Server drivers..." -ForegroundColor Yellow

try {
    # Download
    Invoke-WebRequest -Uri $downloadUrl -OutFile $tempZip -UseBasicParsing
    Write-Host "Download completed" -ForegroundColor Green
    
    # Extract
    if (Test-Path $tempExtract) {
        Remove-Item -Path $tempExtract -Recurse -Force
    }
    Expand-Archive -Path $tempZip -DestinationPath $tempExtract -Force
    Write-Host "Extraction completed" -ForegroundColor Green
    Write-Host ""
    
    # Copy DLL files untuk PHP 8.3 TS x64
    Write-Host "Copying DLL files to WAMP ext directory..." -ForegroundColor Yellow
    
    $dllFiles = @(
        "php_sqlsrv_83_ts_x64.dll",
        "php_pdo_sqlsrv_83_ts_x64.dll"
    )
    
    foreach ($dll in $dllFiles) {
        $sourceDll = Get-ChildItem -Path $tempExtract -Filter $dll -Recurse -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($sourceDll) {
            # Rename tanpa version suffix
            $destName = $dll -replace "_83_ts_x64", ""
            $destPath = Join-Path $phpExtDir $destName
            
            Copy-Item -Path $sourceDll.FullName -Destination $destPath -Force
            Write-Host "Copied $destName" -ForegroundColor Green
        } else {
            Write-Host "Warning: $dll not found" -ForegroundColor Yellow
        }
    }
    Write-Host ""
    
    # Update php.ini
    Write-Host "Updating php.ini..." -ForegroundColor Yellow
    
    if (Test-Path $phpIniPath) {
        $phpIniContent = Get-Content $phpIniPath -Raw
        
        $needUpdate = $false
        
        if ($phpIniContent -notmatch "extension=php_sqlsrv") {
            $phpIniContent += "`nextension=php_sqlsrv"
            $needUpdate = $true
        }
        
        if ($phpIniContent -notmatch "extension=php_pdo_sqlsrv") {
            $phpIniContent += "`nextension=php_pdo_sqlsrv"
            $needUpdate = $true
        }
        
        if ($needUpdate) {
            Set-Content -Path $phpIniPath -Value $phpIniContent -Encoding UTF8
            Write-Host "php.ini updated" -ForegroundColor Green
        } else {
            Write-Host "php.ini already configured" -ForegroundColor Green
        }
    } else {
        Write-Host "php.ini not found!" -ForegroundColor Yellow
    }
    Write-Host ""
    
    # Cleanup
    Remove-Item -Path $tempZip -Force -ErrorAction SilentlyContinue
    Remove-Item -Path $tempExtract -Recurse -Force -ErrorAction SilentlyContinue
    
    Write-Host "=================================================" -ForegroundColor Green
    Write-Host "  Installation Completed!" -ForegroundColor Green
    Write-Host "=================================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "NEXT STEPS:" -ForegroundColor Yellow
    Write-Host "1. Restart WAMP Server (semua services)" -ForegroundColor White
    Write-Host "2. Verify dengan: php -m | Select-String sqlsrv" -ForegroundColor White
    Write-Host "3. Continue with: php artisan migrate" -ForegroundColor White
    Write-Host ""
    
} catch {
    Write-Host "ERROR: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}
