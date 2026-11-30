-- =================================================================
-- Script: Insert Sample Data
-- Database: CindyClaudyaAppDB
-- Author: 2320002 - Cindy Claudya Luahambowo
-- Purpose: Data sample untuk testing
-- =================================================================

USE CindyClaudyaAppDB;
GO

-- ======================================
-- Insert Sample Users
-- Password default: password (hashed dengan bcrypt)
-- ======================================

PRINT 'Memasukkan sample users...';

-- Cek apakah user sudah ada
IF NOT EXISTS (SELECT * FROM users WHERE email = 'cindy@test.com')
BEGIN
    INSERT INTO users (name, email, password, no_hp, created_at, updated_at)
    VALUES (
        'Cindy Claudya Luahambowo',
        'cindy@test.com',
        '$2y$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5NANh6K.dW8O2', -- password: password
        '081234567890',
        GETDATE(),
        GETDATE()
    );
    PRINT '✓ User Cindy Claudya Luahambowo berhasil ditambahkan';
END
ELSE
BEGIN
    PRINT '⚠ User cindy@test.com sudah ada';
END

IF NOT EXISTS (SELECT * FROM users WHERE email = 'admin@test.com')
BEGIN
    INSERT INTO users (name, email, password, no_hp, created_at, updated_at)
    VALUES (
        'Admin User',
        'admin@test.com',
        '$2y$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5NANh6K.dW8O2', -- password: password
        '081298765432',
        GETDATE(),
        GETDATE()
    );
    PRINT '✓ User Admin berhasil ditambahkan';
END
ELSE
BEGIN
    PRINT '⚠ User admin@test.com sudah ada';
END

IF NOT EXISTS (SELECT * FROM users WHERE email = 'test@test.com')
BEGIN
    INSERT INTO users (name, email, password, no_hp, created_at, updated_at)
    VALUES (
        'Test User',
        'test@test.com',
        '$2y$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5NANh6K.dW8O2', -- password: password
        '081234509876',
        GETDATE(),
        GETDATE()
    );
    PRINT '✓ User Test berhasil ditambahkan';
END
ELSE
BEGIN
    PRINT '⚠ User test@test.com sudah ada';
END

GO

PRINT '';
PRINT '========================================';
PRINT 'Sample data berhasil dimasukkan!';
PRINT '========================================';
PRINT 'Total Users: 3';
PRINT '';
PRINT 'Login Credentials:';
PRINT '1. Email: cindy@test.com';
PRINT '   Password: password';
PRINT '   Nama: Cindy Claudya Luahambowo';
PRINT '';
PRINT '2. Email: admin@test.com';
PRINT '   Password: password';
PRINT '   Nama: Admin User';
PRINT '';
PRINT '3. Email: test@test.com';
PRINT '   Password: password';
PRINT '   Nama: Test User';
PRINT '========================================';
GO

-- Tampilkan data users
SELECT 
    id,
    name,
    email,
    no_hp,
    foto,
    created_at
FROM users
ORDER BY id;
GO
