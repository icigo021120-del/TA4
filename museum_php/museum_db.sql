-- ============================================================
--  DATABASE MUSEUM KOTA BANDUNG
--  Jalankan file ini di phpMyAdmin > tab SQL > klik Go
-- ============================================================

CREATE DATABASE IF NOT EXISTS museum_db
    CHARACTER SET utf8
    COLLATE utf8_general_ci;

USE museum_db;

-- ============================================================
-- TABEL 1: users  (untuk login / register)
-- ============================================================
CREATE TABLE IF NOT EXISTS users (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    username   VARCHAR(50)  NOT NULL UNIQUE,
    email      VARCHAR(100) NOT NULL UNIQUE,
    password   VARCHAR(255) NOT NULL,
    role       ENUM('admin','user') DEFAULT 'user',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- TABEL 2: pengunjung  (data utama CRUD)
-- Kolom: id, nama, asal_kota, tgl_kunjung, jenis_tiket,
--        jumlah_orang, no_telepon, status, created_at
-- ============================================================
CREATE TABLE IF NOT EXISTS pengunjung (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    nama         VARCHAR(100) NOT NULL,
    asal_kota    VARCHAR(100) NOT NULL,
    tgl_kunjung  DATE         NOT NULL,
    jenis_tiket  ENUM('Reguler','Pelajar','Rombongan','VIP') DEFAULT 'Reguler',
    jumlah_orang INT          NOT NULL DEFAULT 1,
    no_telepon   VARCHAR(20),
    status       ENUM('Aktif','Selesai','Dibatalkan') DEFAULT 'Aktif',
    created_at   TIMESTAMP    DEFAULT CURRENT_TIMESTAMP
);

-- Data contoh awal
INSERT INTO pengunjung (nama, asal_kota, tgl_kunjung, jenis_tiket, jumlah_orang, no_telepon, status) VALUES
('Budi Santoso',   'Bandung',    '2025-01-10', 'Reguler',   2,  '081234567890', 'Selesai'),
('Siti Rahayu',    'Jakarta',    '2025-01-12', 'Pelajar',   15, '082345678901', 'Selesai'),
('Ahmad Fauzi',    'Surabaya',   '2025-01-15', 'Rombongan', 30, '083456789012', 'Aktif'),
('Dewi Lestari',   'Yogyakarta', '2025-01-20', 'VIP',       4,  '084567890123', 'Aktif'),
('Reza Pratama',   'Medan',      '2025-01-22', 'Reguler',   1,  '085678901234', 'Aktif');
