-- =================================================================
-- Script: Create Database untuk Cindy Claudya App
-- Database: CindyClaudyaAppDB
-- Author: 2320002 - Cindy Claudya Luahambowo
-- Purpose: Modul 12 - Laravel API dengan SQL Server
-- =================================================================

-- Buat database jika belum ada
USE master;
GO

IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'CindyClaudyaAppDB')
BEGIN
    CREATE DATABASE CindyClaudyaAppDB;
    PRINT 'Database CindyClaudyaAppDB berhasil dibuat.';
END
ELSE
BEGIN
    PRINT 'Database CindyClaudyaAppDB sudah ada.';
END
GO

-- Gunakan database yang baru dibuat
USE CindyClaudyaAppDB;
GO

PRINT 'Database CindyClaudyaAppDB siap digunakan.';
GO
