# 🗄️ DATABASE SETUP - SQL SERVER

## Setup Database untuk Cindy Claudya App - Modul 12

**Mahasiswa:** Cindy Claudya Luahambowo (2320002)  
**Database:** SQL Server  
**Database Name:** CindyClaudyaAppDB

---

## 📋 PRASYARAT

1. **SQL Server** sudah terinstall (SQL Server 2019/2022 atau SQL Server Express)
2. **SQL Server Management Studio (SSMS)** (opsional, untuk GUI)
3. **sqlcmd** command-line tool (biasanya terinstall bersama SQL Server)
4. Kredensial login SQL Server (username & password)

---

## 🚀 CARA 1: SETUP OTOMATIS DENGAN POWERSHELL

### Langkah 1: Update Kredensial di setup_database.ps1

Buka file `setup_database.ps1` dan edit bagian konfigurasi:

```powershell
$ServerInstance = "localhost"  # Server SQL Anda
$Username = "sa"               # Username SQL Anda
$Password = "YourPassword"     # Password SQL Anda
```

### Langkah 2: Jalankan Script

```powershell
# Di PowerShell, jalankan:
cd CindyClaudyaAppApi
.\setup_database.ps1
```

Script akan otomatis:
1. ✅ Membuat database `CindyClaudyaAppDB`
2. ✅ Membuat 10 tabel yang dibutuhkan
3. ✅ Memasukkan 3 sample user untuk testing

---

## 🛠️ CARA 2: SETUP MANUAL DENGAN SSMS

### Langkah 1: Buka SQL Server Management Studio

1. Connect ke SQL Server Anda
2. Pilih **New Query**

### Langkah 2: Execute SQL Scripts

Execute script berikut secara berurutan:

#### A. Create Database
```sql
-- File: database/sql/create_database.sql
-- Copy-paste seluruh isi file dan execute
```

#### B. Create Tables
```sql
-- File: database/sql/create_tables.sql
-- Copy-paste seluruh isi file dan execute
```

#### C. Insert Sample Data
```sql
-- File: database/sql/insert_sample_data.sql
-- Copy-paste seluruh isi file dan execute
```

---

## 🔧 KONFIGURASI LARAVEL

### Langkah 1: Update .env File

Edit file `.env` di root folder Laravel:

```env
DB_CONNECTION=sqlsrv
DB_HOST=127.0.0.1
DB_PORT=1433
DB_DATABASE=CindyClaudyaAppDB
DB_USERNAME=sa
DB_PASSWORD=YourPasswordHere
```

**Catatan:**
- Jika menggunakan **Windows Authentication**, kosongkan `DB_USERNAME` dan `DB_PASSWORD`
- Jika SQL Server di komputer lain, ubah `DB_HOST` dengan IP address

### Langkah 2: Clear Cache Laravel

```bash
php artisan config:clear
php artisan cache:clear
```

### Langkah 3: Test Koneksi Database

```bash
php artisan tinker
```

Lalu ketik:
```php
DB::connection()->getPdo();
```

Jika berhasil, akan muncul objek PDO tanpa error.

---

## 📊 STRUKTUR DATABASE

### Database: CindyClaudyaAppDB

**Total Tabel: 10**

#### 1. users
Menyimpan data pengguna aplikasi
- `id` (BIGINT, Primary Key)
- `name` (NVARCHAR 255)
- `email` (NVARCHAR 255, Unique)
- `password` (NVARCHAR 255, Hashed)
- `no_hp` (NVARCHAR 20, Nullable)
- `foto` (NVARCHAR 500, Nullable) - Path foto profil
- `created_at`, `updated_at`

#### 2. personal_access_tokens
Laravel Sanctum API tokens
- `id`, `tokenable_type`, `tokenable_id`
- `name`, `token`, `abilities`
- `last_used_at`, `expires_at`

#### 3. password_reset_tokens
Token reset password

#### 4. sessions
Session aplikasi

#### 5-10. Tabel Sistem Laravel
- `migrations` - Tracking migrasi
- `cache`, `cache_locks` - Cache storage
- `jobs`, `job_batches` - Queue system
- `failed_jobs` - Failed jobs log

---

## 👥 SAMPLE DATA

Script otomatis membuat 3 user untuk testing:

| Email | Password | Nama | No HP |
|-------|----------|------|-------|
| cindy@test.com | password | Cindy Claudya Luahambowo | 081234567890 |
| admin@test.com | password | Admin User | 081298765432 |
| test@test.com | password | Test User | 081234509876 |

**Catatan:** Password di-hash dengan bcrypt

---

## 🔍 VERIFIKASI DATABASE

### 1. Cek Database Dibuat
```sql
USE master;
SELECT name FROM sys.databases WHERE name = 'CindyClaudyaAppDB';
```

### 2. Cek Tabel Dibuat
```sql
USE CindyClaudyaAppDB;
SELECT TABLE_NAME 
FROM INFORMATION_SCHEMA.TABLES 
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;
```

### 3. Cek Sample Users
```sql
USE CindyClaudyaAppDB;
SELECT id, name, email, no_hp, created_at 
FROM users 
ORDER BY id;
```

---

## 🐛 TROUBLESHOOTING

### Error: "Login failed for user 'sa'"
**Solusi:**
1. Pastikan SQL Server Authentication mode: **Mixed Mode** (SQL + Windows)
2. Enable user 'sa' di SSMS: Security → Logins → sa → Properties → Status → Enabled
3. Restart SQL Server service

### Error: "Cannot open database"
**Solusi:**
1. Pastikan database sudah dibuat dengan menjalankan `create_database.sql`
2. Cek nama database di .env sesuai dengan yang dibuat

### Error: "sqlcmd not found"
**Solusi:**
1. Install SQL Server Command Line Utilities
2. Download: https://docs.microsoft.com/en-us/sql/tools/sqlcmd-utility
3. Atau gunakan SSMS untuk execute SQL scripts secara manual

### Error: "Driver not found"
**Solusi:**
1. Install PHP SQL Server drivers
2. Download dari: https://github.com/microsoft/msphpsql/releases
3. Copy DLL ke folder `php/ext`
4. Enable di `php.ini`:
   ```ini
   extension=php_sqlsrv.dll
   extension=php_pdo_sqlsrv.dll
   ```

### Error: "SQLSTATE[IMSSP]: This extension requires the Microsoft ODBC Driver"
**Solusi:**
1. Install Microsoft ODBC Driver for SQL Server
2. Download: https://docs.microsoft.com/en-us/sql/connect/odbc/download-odbc-driver-for-sql-server
3. Pilih versi terbaru untuk Windows

---

## 🎯 TESTING API DENGAN SQL SERVER

Setelah database setup selesai, test API:

### 1. Register User Baru
```bash
curl -X POST http://192.168.1.206:8000/api/register \
  -H "Content-Type: application/json" \
  -d '{
    "name": "New User",
    "email": "newuser@test.com",
    "no_hp": "081234567890",
    "password": "password123",
    "password_confirmation": "password123"
  }'
```

### 2. Login
```bash
curl -X POST http://192.168.1.206:8000/api/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "cindy@test.com",
    "password": "password"
  }'
```

### 3. Get Profile (dengan token)
```bash
curl -X GET http://192.168.1.206:8000/api/profile \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

---

## 📁 FILE STRUKTUR

```
CindyClaudyaAppApi/
├── database/
│   ├── sql/
│   │   ├── create_database.sql      ← Script buat database
│   │   ├── create_tables.sql        ← Script buat tabel
│   │   └── insert_sample_data.sql   ← Script insert data sample
│   └── migrations/
│       ├── 0001_01_01_000000_create_users_table.php
│       ├── 0001_01_01_000001_create_cache_table.php
│       ├── 0001_01_01_000002_create_jobs_table.php
│       └── 2024_01_01_000003_create_personal_access_tokens_table.php
├── setup_database.ps1               ← Script PowerShell otomatis
├── DATABASE_SETUP_README.md         ← File ini
└── .env                             ← Konfigurasi database
```

---

## ✅ CHECKLIST SETUP

Sebelum mulai testing, pastikan:

- [ ] SQL Server sudah berjalan
- [ ] Database `CindyClaudyaAppDB` sudah dibuat
- [ ] 10 tabel sudah ada di database
- [ ] 3 sample user sudah ter-insert
- [ ] File `.env` sudah dikonfigurasi dengan benar
- [ ] `php artisan config:clear` sudah dijalankan
- [ ] Test koneksi dengan `php artisan tinker` berhasil
- [ ] Laravel server berjalan: `php artisan serve --host=0.0.0.0 --port=8000`

---

## 🎓 INFORMASI

**Nama:** Cindy Claudya Luahambowo  
**No BP:** 2320002  
**Modul:** 12 - Update Profil, Ganti Sandi, Upload Foto WebP  
**Database:** SQL Server (CindyClaudyaAppDB)  
**Backend:** Laravel 13 + PHP 8.3  
**Frontend:** React Native Expo SDK 58+

---

**Setup database selesai! Silakan lanjut ke testing aplikasi.** 🚀
