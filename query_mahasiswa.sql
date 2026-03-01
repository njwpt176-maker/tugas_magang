-- ============================================
-- MEMBUAT DATABASE
-- ============================================
CREATE DATABASE IF NOT EXISTS db_magang;
USE db_magang;

-- ============================================
-- MEMBUAT TABEL MAHASISWA
-- ============================================
CREATE TABLE IF NOT EXISTS mahasiswa (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    umur INT,
    ipk DECIMAL(3,2),
    tanggal_lahir DATE,
    status_cuti BOOLEAN DEFAULT FALSE
);

-- ============================================
-- INSERT 5 DATA MAHASISWA
-- ============================================
INSERT INTO mahasiswa (nama, umur, ipk, tanggal_lahir, status_cuti) VALUES
('Budi Santoso', 20, 3.75, '2003-05-12', FALSE),
('Ani Wijaya', 21, 3.50, '2002-08-25', FALSE),
('Citra Dewi', 19, 3.90, '2004-02-14', FALSE),
('Dedi Kurniawan', 22, 3.25, '2001-11-30', TRUE),
('Eka Putri', 20, 3.60, '2003-03-17', FALSE);

-- ============================================
-- TAMPILKAN DATA SETELAH INSERT
-- ============================================
SELECT '=== DATA SETELAH INSERT ===' AS ' ';
SELECT * FROM mahasiswa;

-- ============================================
-- UPDATE 1 DATA MAHASISWA (ID = 3)
-- ============================================
UPDATE mahasiswa 
SET ipk = 3.95, status_cuti = TRUE 
WHERE id = 3;

-- ============================================
-- TAMPILKAN DATA SETELAH UPDATE
-- ============================================
SELECT '=== DATA SETELAH UPDATE (ID=3) ===' AS ' ';
SELECT * FROM mahasiswa;

-- ============================================
-- DELETE 1 DATA MAHASISWA (ID = 4)
-- ============================================
DELETE FROM mahasiswa 
WHERE id = 4;

-- ============================================
-- TAMPILKAN DATA SETELAH DELETE
-- ============================================
SELECT '=== DATA SETELAH DELETE (ID=4) ===' AS ' ';
SELECT * FROM mahasiswa;

-- ============================================
-- TAMPILKAN DATA AKHIR
-- ============================================
SELECT '=== DATA MAHASISWA AKHIR ===' AS ' ';
SELECT * FROM mahasiswa;