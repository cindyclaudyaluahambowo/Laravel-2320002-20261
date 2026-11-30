# Script untuk download dan install SQL Server driver untuk PHP 8.3
# Pastikan PHP directory ada di PATH environment

Write-Host "=== Installing SQL Server Driver for PHP 8.3 ===" -ForegroundColor Green

# Cek PHP location
$phpPath = (Get-Command php -ErrorAction SilentlyContinue).Source
if (-not $phpPath) {
    Write-Host "ERROR: PHP tidak ditemukan di PATH!" -ForegroundColor Red
    exit 1
}

$phpDir = Split-Path $phpPath -Parent
$phpExtDir = Join-Path $phpDir "ext"
$phpIniPath = Join-Path $phpDir "php.ini"

Write-Host "PHP Directory: $phpDir" -ForegroundColor Cyan
Write-Host "PHP Extensions Directory: $phpExtDir" -ForegroundColor Cyan
Write-Host "PHP INI Path: $phpIniPath" -ForegroundColor Cyan

# Download URL untuk PHP 8.3 TS (Thread Safe) x64
$downloadUrl = "https://github.com/microsoft/msphpsql/releases/download/v5.12.0/Windows-8.3.zip"
$tempZip = Join-Path $env:TEMP "sqlsrv_php83.zip"
$tempExtract = Join-Path $env:TEMP "sqlsrv_extract"

Write-Host "`nDownloading SQL Server drivers..." -ForegroundColor Yellow

try {
    # Download driver
    Invoke-WebRequest -Uri $downloadUrl -OutFile $tempZip -UseBasicParsing
    Write-Host "✓ Download completed" -ForegroundColor Green
    
    # Extract
    Expand-Archive -Path $tempZip -DestinationPath $tempExtract -Force
    Write-Host "✓ Extraction completed" -ForegroundColor Green
    
    # Copy DLL files ke PHP ext directory
    # Untuk PHP 8.3 TS x64
    $dllFiles = @(
        "php_sqlsrv_83_ts_x64.dll",
        "php_pdo_sqlsrv_83_ts_x64.dll"
    )
    
    foreach ($dll in $dllFiles) {
        $sourceDll = Get-ChildItem -Path $tempExtract -Filter $dll -Recurse -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($sourceDll) {
            $destName = $dll -replace "_83_ts_x64", ""
            $destPath = Join-Path $phpExtDir $destName
            Copy-Item -Path $sourceDll.FullName -Destination $destPath -Force
            Write-Host "✓ Copied $destName to $phpExtDir" -ForegroundColor Green
        } else {
            Write-Host "⚠ Warning: $dll not found in archive" -ForegroundColor Yellow
        }
    }
    
    # Update php.ini
    Write-Host "`nUpdating php.ini..." -ForegroundColor Yellow
    
    if (Test-Path $phpIniPath) {
        $phpIniContent = Get-Content $phpIniPath -Raw
        
        $extensionsToAdd = @()
        
        if ($phpIniContent -notmatch "extension=php_sqlsrv\.dll") {
            $extensionsToAdd += "extension=php_sqlsrv.dll"
        }
        
        if ($phpIniContent -notmatch "extension=php_pdo_sqlsrv\.dll") {
            $extensionsToAdd += "extension=php_pdo_sqlsrv.dll"
        }
        
        if ($extensionsToAdd.Count -gt 0) {
            # Cari section [Extensions] atau tambahkan di akhir
            if ($phpIniContent -match ";\s*Extensions") {
                $phpIniContent = $phpIniContent -replace "(;\s*Extensions)", "`$1`n$($extensionsToAdd -join "`n")`n"
            } else {
                $phpIniContent += "`n`n; SQL Server Extensions`n$($extensionsToAdd -join "`n")`n"
            }
            
            Set-Content -Path $phpIniPath -Value $phpIniContent -Encoding UTF8
            Write-Host "✓ php.ini updated" -ForegroundColor Green
        } else {
            Write-Host "✓ php.ini already configured" -ForegroundColor Green
        }
    } else {
        Write-Host "⚠ Warning: php.ini not found at $phpIniPath" -ForegroundColor Yellow
        Write-Host "Please add manually:" -ForegroundColor Yellow
        Write-Host "  extension=php_sqlsrv.dll" -ForegroundColor Cyan
        Write-Host "  extension=php_pdo_sqlsrv.dll" -ForegroundColor Cyan
    }
    
    # Cleanup
    Remove-Item -Path $tempZip -Force -ErrorAction SilentlyContinue
    Remove-Item -Path $tempExtract -Recurse -Force -ErrorAction SilentlyContinue
    
    Write-Host "`n=== Installation Completed! ===" -ForegroundColor Green
    Write-Host "`nVerifying installation..." -ForegroundColor Yellow
    
    # Verify
    $verification = php -m | Select-String -Pattern "sqlsrv|pdo_sqlsrv"
    if ($verification) {
        Write-Host "✓ SQL Server drivers loaded successfully!" -ForegroundColor Green
        Write-Host $verification -ForegroundColor Cyan
    } else {
        Write-Host "⚠ Drivers installed but not loaded yet. Please restart your terminal/server." -ForegroundColor Yellow
    }
    
} catch {
    Write-Host "ERROR: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}
