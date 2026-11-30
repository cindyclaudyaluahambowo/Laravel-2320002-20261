-- =================================================================
-- Script: Create Tables untuk Cindy Claudya App
-- Database: CindyClaudyaAppDB
-- Author: 2320002 - Cindy Claudya Luahambowo
-- Purpose: Modul 12 - Tabel Users dengan Sanctum Authentication
-- =================================================================

USE CindyClaudyaAppDB;
GO

-- ======================================
-- Tabel: users
-- Purpose: Menyimpan data user/pengguna
-- ======================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'users')
BEGIN
    CREATE TABLE users (
        id BIGINT IDENTITY(1,1) PRIMARY KEY,
        name NVARCHAR(255) NOT NULL,
        email NVARCHAR(255) NOT NULL UNIQUE,
        email_verified_at DATETIME2 NULL,
        password NVARCHAR(255) NOT NULL,
        no_hp NVARCHAR(20) NULL,
        foto NVARCHAR(500) NULL,
        remember_token NVARCHAR(100) NULL,
        created_at DATETIME2 NULL DEFAULT GETDATE(),
        updated_at DATETIME2 NULL DEFAULT GETDATE()
    );
    
    CREATE INDEX idx_users_email ON users(email);
    
    PRINT 'Tabel users berhasil dibuat.';
END
ELSE
BEGIN
    PRINT 'Tabel users sudah ada.';
END
GO

-- ======================================
-- Tabel: password_reset_tokens
-- Purpose: Token reset password
-- ======================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'password_reset_tokens')
BEGIN
    CREATE TABLE password_reset_tokens (
        email NVARCHAR(255) PRIMARY KEY,
        token NVARCHAR(255) NOT NULL,
        created_at DATETIME2 NULL DEFAULT GETDATE()
    );
    
    PRINT 'Tabel password_reset_tokens berhasil dibuat.';
END
ELSE
BEGIN
    PRINT 'Tabel password_reset_tokens sudah ada.';
END
GO

-- ======================================
-- Tabel: sessions
-- Purpose: Menyimpan session aplikasi
-- ======================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'sessions')
BEGIN
    CREATE TABLE sessions (
        id NVARCHAR(255) PRIMARY KEY,
        user_id BIGINT NULL,
        ip_address NVARCHAR(45) NULL,
        user_agent TEXT NULL,
        payload TEXT NOT NULL,
        last_activity INT NOT NULL
    );
    
    CREATE INDEX idx_sessions_user_id ON sessions(user_id);
    CREATE INDEX idx_sessions_last_activity ON sessions(last_activity);
    
    PRINT 'Tabel sessions berhasil dibuat.';
END
ELSE
BEGIN
    PRINT 'Tabel sessions sudah ada.';
END
GO

-- ======================================
-- Tabel: personal_access_tokens
-- Purpose: Laravel Sanctum API Tokens
-- ======================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'personal_access_tokens')
BEGIN
    CREATE TABLE personal_access_tokens (
        id BIGINT IDENTITY(1,1) PRIMARY KEY,
        tokenable_type NVARCHAR(255) NOT NULL,
        tokenable_id BIGINT NOT NULL,
        name NVARCHAR(255) NOT NULL,
        token NVARCHAR(64) NOT NULL UNIQUE,
        abilities TEXT NULL,
        last_used_at DATETIME2 NULL,
        expires_at DATETIME2 NULL,
        created_at DATETIME2 NULL DEFAULT GETDATE(),
        updated_at DATETIME2 NULL DEFAULT GETDATE()
    );
    
    CREATE INDEX idx_personal_access_tokens_tokenable ON personal_access_tokens(tokenable_type, tokenable_id);
    CREATE INDEX idx_personal_access_tokens_token ON personal_access_tokens(token);
    
    PRINT 'Tabel personal_access_tokens berhasil dibuat.';
END
ELSE
BEGIN
    PRINT 'Tabel personal_access_tokens sudah ada.';
END
GO

-- ======================================
-- Tabel: migrations
-- Purpose: Tracking migrasi Laravel
-- ======================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'migrations')
BEGIN
    CREATE TABLE migrations (
        id INT IDENTITY(1,1) PRIMARY KEY,
        migration NVARCHAR(255) NOT NULL,
        batch INT NOT NULL
    );
    
    PRINT 'Tabel migrations berhasil dibuat.';
END
ELSE
BEGIN
    PRINT 'Tabel migrations sudah ada.';
END
GO

-- ======================================
-- Tabel: cache
-- Purpose: Laravel cache storage
-- ======================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cache')
BEGIN
    CREATE TABLE cache (
        [key] NVARCHAR(255) PRIMARY KEY,
        value TEXT NOT NULL,
        expiration INT NOT NULL
    );
    
    PRINT 'Tabel cache berhasil dibuat.';
END
ELSE
BEGIN
    PRINT 'Tabel cache sudah ada.';
END
GO

-- ======================================
-- Tabel: cache_locks
-- Purpose: Laravel cache locks
-- ======================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cache_locks')
BEGIN
    CREATE TABLE cache_locks (
        [key] NVARCHAR(255) PRIMARY KEY,
        owner NVARCHAR(255) NOT NULL,
        expiration INT NOT NULL
    );
    
    PRINT 'Tabel cache_locks berhasil dibuat.';
END
ELSE
BEGIN
    PRINT 'Tabel cache_locks sudah ada.';
END
GO

-- ======================================
-- Tabel: jobs
-- Purpose: Laravel queue jobs
-- ======================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'jobs')
BEGIN
    CREATE TABLE jobs (
        id BIGINT IDENTITY(1,1) PRIMARY KEY,
        queue NVARCHAR(255) NOT NULL,
        payload TEXT NOT NULL,
        attempts TINYINT NOT NULL,
        reserved_at INT NULL,
        available_at INT NOT NULL,
        created_at INT NOT NULL
    );
    
    CREATE INDEX idx_jobs_queue ON jobs(queue);
    
    PRINT 'Tabel jobs berhasil dibuat.';
END
ELSE
BEGIN
    PRINT 'Tabel jobs sudah ada.';
END
GO

-- ======================================
-- Tabel: job_batches
-- Purpose: Laravel job batches
-- ======================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'job_batches')
BEGIN
    CREATE TABLE job_batches (
        id NVARCHAR(255) PRIMARY KEY,
        name NVARCHAR(255) NOT NULL,
        total_jobs INT NOT NULL,
        pending_jobs INT NOT NULL,
        failed_jobs INT NOT NULL,
        failed_job_ids TEXT NOT NULL,
        options TEXT NULL,
        cancelled_at INT NULL,
        created_at INT NOT NULL,
        finished_at INT NULL
    );
    
    PRINT 'Tabel job_batches berhasil dibuat.';
END
ELSE
BEGIN
    PRINT 'Tabel job_batches sudah ada.';
END
GO

-- ======================================
-- Tabel: failed_jobs
-- Purpose: Laravel failed jobs
-- ======================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'failed_jobs')
BEGIN
    CREATE TABLE failed_jobs (
        id BIGINT IDENTITY(1,1) PRIMARY KEY,
        uuid NVARCHAR(255) NOT NULL UNIQUE,
        connection TEXT NOT NULL,
        queue TEXT NOT NULL,
        payload TEXT NOT NULL,
        exception TEXT NOT NULL,
        failed_at DATETIME2 NOT NULL DEFAULT GETDATE()
    );
    
    CREATE INDEX idx_failed_jobs_uuid ON failed_jobs(uuid);
    
    PRINT 'Tabel failed_jobs berhasil dibuat.';
END
ELSE
BEGIN
    PRINT 'Tabel failed_jobs sudah ada.';
END
GO

PRINT '';
PRINT '========================================';
PRINT 'Semua tabel berhasil dibuat!';
PRINT '========================================';
PRINT 'Database: CindyClaudyaAppDB';
PRINT 'Total Tabel: 10';
PRINT '  - users';
PRINT '  - personal_access_tokens';
PRINT '  - password_reset_tokens';
PRINT '  - sessions';
PRINT '  - migrations';
PRINT '  - cache';
PRINT '  - cache_locks';
PRINT '  - jobs';
PRINT '  - job_batches';
PRINT '  - failed_jobs';
PRINT '========================================';
GO
