/*
DATABASE LATIHAN: Bank_Analytics
Seluruh data di file ini adalah data SIMULASI/FIKTIF untuk pembelajaran.
Jangan gunakan data nasabah asli untuk latihan.
Jalankan script ini di SQL Server Management Studio (SSMS).
*/

IF DB_ID(N'Bank_Analytics') IS NULL
BEGIN
    CREATE DATABASE Bank_Analytics;
END;
GO

USE Bank_Analytics;
GO

-- Jika script dijalankan ulang, hapus tabel anak terlebih dahulu.
IF OBJECT_ID(N'dbo.Monitoring', N'U') IS NOT NULL DROP TABLE dbo.Monitoring;
IF OBJECT_ID(N'dbo.Transaksi', N'U') IS NOT NULL DROP TABLE dbo.Transaksi;
IF OBJECT_ID(N'dbo.Nasabah', N'U') IS NOT NULL DROP TABLE dbo.Nasabah;
GO

CREATE TABLE dbo.Nasabah (
    ID_Nasabah INT NOT NULL PRIMARY KEY,
    Nama_Nasabah NVARCHAR(100) NOT NULL,
    No_Rekening VARCHAR(20) NOT NULL UNIQUE,
    Tanggal_Daftar DATE NOT NULL,
    Kota NVARCHAR(50) NOT NULL
);

CREATE TABLE dbo.Transaksi (
    ID_Transaksi VARCHAR(10) NOT NULL PRIMARY KEY,
    ID_Nasabah INT NOT NULL,
    Tanggal_Transaksi DATETIME2(0) NOT NULL,
    Jenis_Transaksi NVARCHAR(30) NOT NULL,
    Nominal DECIMAL(18,2) NOT NULL CHECK (Nominal >= 0),
    Channel NVARCHAR(30) NOT NULL,
    Status_Transaksi NVARCHAR(20) NOT NULL,
    CONSTRAINT FK_Transaksi_Nasabah FOREIGN KEY (ID_Nasabah)
        REFERENCES dbo.Nasabah(ID_Nasabah)
);

CREATE TABLE dbo.Monitoring (
    ID_Monitoring VARCHAR(10) NOT NULL PRIMARY KEY,
    ID_Transaksi VARCHAR(10) NOT NULL,
    Status_Monitoring NVARCHAR(30) NOT NULL,
    Keterangan NVARCHAR(250) NULL,
    CONSTRAINT FK_Monitoring_Transaksi FOREIGN KEY (ID_Transaksi)
        REFERENCES dbo.Transaksi(ID_Transaksi)
);
GO

INSERT INTO dbo.Nasabah (ID_Nasabah, Nama_Nasabah, No_Rekening, Tanggal_Daftar, Kota)
VALUES
(1001, N'Andi Pratama', 'REK-1001', '2024-01-15', N'Jakarta'),
(1002, N'Budi Santoso', 'REK-1002', '2023-08-02', N'Tangerang'),
(1003, N'Citra Lestari', 'REK-1003', '2025-02-11', N'Bekasi'),
(1004, N'Deni Kurniawan', 'REK-1004', '2022-11-20', N'Depok'),
(1005, N'Eka Wulandari', 'REK-1005', '2025-06-03', N'Bogor'),
(1006, N'Fajar Ramadhan', 'REK-1006', '2024-04-18', N'Jakarta'),
(1007, N'Gita Maharani', 'REK-1007', '2023-12-09', N'Tangerang'),
(1008, N'Hendra Saputra', 'REK-1008', '2025-09-14', N'Bekasi'),
(1009, N'Intan Permata', 'REK-1009', '2022-05-27', N'Depok'),
(1010, N'Joko Firmansyah', 'REK-1010', '2024-07-30', N'Bogor');

INSERT INTO dbo.Transaksi
(ID_Transaksi, ID_Nasabah, Tanggal_Transaksi, Jenis_Transaksi, Nominal, Channel, Status_Transaksi)
VALUES
('TRX0001', 1004, '2026-12-01 13:13:00', N'Transfer', 125000, N'Teller', N'Berhasil'),
('TRX0002', 1007, '2026-12-01 18:26:00', N'Tarik Tunai', 500000, N'ATM', N'Berhasil'),
('TRX0003', 1010, '2026-12-01 23:39:00', N'Transfer', 125000, N'Internet Banking', N'Berhasil'),
('TRX0004', 1004, '2026-12-02 04:52:00', N'Transfer', 75000, N'Mobile Banking', N'Berhasil'),
('TRX0005', 1007, '2026-12-02 09:05:00', N'Tarik Tunai', 500000, N'Mobile Banking', N'Berhasil'),
('TRX0006', 1010, '2026-12-02 14:18:00', N'Pembayaran', 500000, N'ATM', N'Berhasil'),
('TRX0007', 1003, '2026-12-05 09:10:00', N'Transfer', 4900000, N'Mobile Banking', N'Berhasil'),
('TRX0008', 1003, '2026-12-05 09:18:00', N'Transfer', 4900000, N'Mobile Banking', N'Berhasil'),
('TRX0009', 1003, '2026-12-05 09:26:00', N'Transfer', 4900000, N'Mobile Banking', N'Berhasil'),
('TRX0010', 1003, '2026-12-03 10:10:00', N'Transfer', 1200000, N'Mobile Banking', N'Berhasil'),
('TRX0011', 1006, '2026-12-03 15:23:00', N'Transfer', 2500000, N'Teller', N'Berhasil'),
('TRX0012', 1010, '2026-12-03 20:36:00', N'Setor Tunai', 1200000, N'Mobile Banking', N'Berhasil'),
('TRX0013', 1003, '2026-12-04 01:49:00', N'Transfer', 5000000, N'Internet Banking', N'Berhasil'),
('TRX0014', 1006, '2026-12-04 06:02:00', N'Setor Tunai', 125000, N'Teller', N'Berhasil'),
('TRX0015', 1009, '2026-12-04 11:15:00', N'Transfer', 500000, N'Mobile Banking', N'Berhasil'),
('TRX0016', 1003, '2026-12-04 16:28:00', N'Setor Tunai', 500000, N'Mobile Banking', N'Berhasil'),
('TRX0017', 1006, '2026-12-04 21:41:00', N'Transfer', 500000, N'Internet Banking', N'Berhasil'),
('TRX0018', 1006, '2026-12-10 01:15:00', N'Transfer', 15000000, N'Internet Banking', N'Berhasil'),
('TRX0019', 1006, '2026-12-10 01:27:00', N'Transfer', 15000000, N'Internet Banking', N'Berhasil'),
('TRX0020', 1006, '2026-12-05 12:20:00', N'Setor Tunai', 500000, N'Mobile Banking', N'Berhasil'),
('TRX0021', 1009, '2026-12-05 17:33:00', N'Tarik Tunai', 250000, N'ATM', N'Berhasil'),
('TRX0022', 1002, '2026-12-05 22:46:00', N'Pembayaran', 5000000, N'Teller', N'Berhasil'),
('TRX0023', 1005, '2026-12-06 03:59:00', N'Setor Tunai', 500000, N'Mobile Banking', N'Berhasil'),
('TRX0024', 1009, '2026-12-06 08:12:00', N'Transfer', 500000, N'Teller', N'Berhasil'),
('TRX0025', 1002, '2026-12-06 13:25:00', N'Setor Tunai', 2500000, N'Mobile Banking', N'Berhasil'),
('TRX0026', 1005, '2026-12-06 18:38:00', N'Setor Tunai', 500000, N'ATM', N'Berhasil'),
('TRX0027', 1008, '2026-12-06 23:51:00', N'Pembayaran', 5000000, N'Internet Banking', N'Berhasil'),
('TRX0028', 1002, '2026-12-07 04:04:00', N'Setor Tunai', 250000, N'ATM', N'Berhasil'),
('TRX0029', 1005, '2026-12-07 09:17:00', N'Setor Tunai', 500000, N'Internet Banking', N'Berhasil'),
('TRX0030', 1008, '2026-12-07 14:30:00', N'Setor Tunai', 2500000, N'ATM', N'Berhasil'),
('TRX0031', 1008, '2026-12-18 02:40:00', N'Transfer', 27500000, N'Mobile Banking', N'Berhasil'),
('TRX0032', 1005, '2026-12-08 00:56:00', N'Transfer', 75000, N'ATM', N'Berhasil'),
('TRX0033', 1008, '2026-12-08 05:09:00', N'Pembayaran', 250000, N'Mobile Banking', N'Berhasil'),
('TRX0034', 1001, '2026-12-08 10:22:00', N'Pembayaran', 2500000, N'Internet Banking', N'Berhasil'),
('TRX0035', 1004, '2026-12-08 15:35:00', N'Transfer', 850000, N'Mobile Banking', N'Berhasil'),
('TRX0036', 1008, '2026-12-08 20:48:00', N'Setor Tunai', 850000, N'Mobile Banking', N'Berhasil'),
('TRX0037', 1001, '2026-12-09 01:01:00', N'Pembayaran', 850000, N'ATM', N'Berhasil'),
('TRX0038', 1004, '2026-12-09 06:14:00', N'Transfer', 5000000, N'Teller', N'Berhasil'),
('TRX0039', 1007, '2026-12-09 11:27:00', N'Transfer', 250000, N'Teller', N'Berhasil'),
('TRX0040', 1001, '2026-12-09 16:40:00', N'Tarik Tunai', 500000, N'Teller', N'Berhasil'),
('TRX0041', 1004, '2026-12-09 21:53:00', N'Transfer', 250000, N'Teller', N'Berhasil'),
('TRX0042', 1010, '2026-12-22 14:05:00', N'Tarik Tunai', 18500000, N'ATM', N'Berhasil'),
('TRX0043', 1010, '2026-12-10 07:19:00', N'Setor Tunai', 1200000, N'ATM', N'Berhasil'),
('TRX0044', 1004, '2026-12-10 12:32:00', N'Tarik Tunai', 75000, N'Mobile Banking', N'Berhasil'),
('TRX0045', 1007, '2026-12-10 17:45:00', N'Pembayaran', 125000, N'Mobile Banking', N'Berhasil'),
('TRX0046', 1010, '2026-12-10 22:58:00', N'Tarik Tunai', 250000, N'Internet Banking', N'Berhasil'),
('TRX0047', 1003, '2026-12-11 03:11:00', N'Setor Tunai', 250000, N'Internet Banking', N'Berhasil'),
('TRX0048', 1007, '2026-12-01 08:24:00', N'Tarik Tunai', 500000, N'Teller', N'Berhasil'),
('TRX0049', 1010, '2026-12-01 13:37:00', N'Setor Tunai', 2500000, N'Internet Banking', N'Berhasil'),
('TRX0050', 1003, '2026-12-01 18:50:00', N'Transfer', 5000000, N'ATM', N'Berhasil');

INSERT INTO dbo.Monitoring (ID_Monitoring, ID_Transaksi, Status_Monitoring, Keterangan)
VALUES
('MON001', 'TRX0007', N'Perlu Review', N'Beberapa transaksi berdekatan dengan nominal mirip; perlu pemeriksaan.'),
('MON002', 'TRX0008', N'Perlu Review', N'Transaksi berdekatan; verifikasi konteks dan profil nasabah.'),
('MON003', 'TRX0009', N'Perlu Review', N'Pola transaksi berulang dalam waktu singkat.'),
('MON004', 'TRX0018', N'Perlu Review', N'Nominal relatif besar dan terjadi pada jam dini hari.'),
('MON005', 'TRX0019', N'Perlu Review', N'Nominal relatif besar dan terjadi pada jam dini hari.'),
('MON006', 'TRX0031', N'Perlu Review', N'Nominal besar; perlu dibandingkan dengan profil transaksi.'),
('MON007', 'TRX0042', N'Perlu Review', N'Penarikan tunai bernominal besar; perlu verifikasi.'),
('MON008', 'TRX0001', N'Normal', N'Tidak ada indikator awal pada aturan latihan.'),
('MON009', 'TRX0012', N'Normal', N'Tidak ada indikator awal pada aturan latihan.'),
('MON010', 'TRX0025', N'Normal', N'Tidak ada indikator awal pada aturan latihan.');

-- =========================================================
-- CEK DATA: jalankan query berikut satu per satu untuk latihan
-- =========================================================

-- 1. Tampilkan seluruh data nasabah
SELECT * FROM dbo.Nasabah;

-- 2. Tampilkan transaksi dengan nominal di atas Rp10.000.000
SELECT *
FROM dbo.Transaksi
WHERE Nominal > 10000000
ORDER BY Nominal DESC;

-- 3. Hitung jumlah transaksi
SELECT COUNT(*) AS Jumlah_Transaksi
FROM dbo.Transaksi;

-- 4. Hitung total nominal transaksi per nasabah
SELECT n.Nama_Nasabah, SUM(t.Nominal) AS Total_Transaksi
FROM dbo.Nasabah AS n
INNER JOIN dbo.Transaksi AS t ON n.ID_Nasabah = t.ID_Nasabah
GROUP BY n.Nama_Nasabah
ORDER BY Total_Transaksi DESC;

-- 5. Lihat transaksi yang masuk daftar review latihan
SELECT t.ID_Transaksi, n.Nama_Nasabah, t.Tanggal_Transaksi,
       t.Nominal, t.Channel, m.Status_Monitoring, m.Keterangan
FROM dbo.Transaksi AS t
INNER JOIN dbo.Nasabah AS n ON t.ID_Nasabah = n.ID_Nasabah
INNER JOIN dbo.Monitoring AS m ON t.ID_Transaksi = m.ID_Transaksi
WHERE m.Status_Monitoring = N'Perlu Review'
ORDER BY t.Tanggal_Transaksi;

-- Catatan: "Perlu Review" adalah label latihan, bukan bukti fraud.
