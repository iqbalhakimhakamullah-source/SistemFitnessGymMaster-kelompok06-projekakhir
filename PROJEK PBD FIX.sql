CREATE DATABASE fitness_gym_master;
USE fitness_gym_master;

CREATE TABLE anggota (
    id_anggota INT PRIMARY KEY AUTO_INCREMENT,
    nama_lengkap VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telepon VARCHAR(20),
    tanggal_daftar DATE,
    alamat TEXT
);

CREATE TABLE instruktur (
    id_instruktur INT PRIMARY KEY AUTO_INCREMENT,
    nama_instruktur VARCHAR(100) NOT NULL,
    spesialisasi VARCHAR(100),
    telepon VARCHAR(20),
    email VARCHAR(100)
);

CREATE TABLE jenis_member (
    id_jenis INT PRIMARY KEY AUTO_INCREMENT,
    nama_jenis VARCHAR(50) NOT NULL,
    durasi_bulan INT,
    harga DECIMAL(12,2),
    fasilitas TEXT
);

CREATE TABLE jadwal_kelas (
    id_jadwal INT PRIMARY KEY AUTO_INCREMENT,
    hari VARCHAR(20),
    jam_mulai TIME,
    jam_selesai TIME,
    nama_kelas VARCHAR(100),
    id_instruktur INT,
    FOREIGN KEY (id_instruktur) REFERENCES instruktur(id_instruktur)
);

CREATE TABLE peralatan_gym (
    id_alat INT PRIMARY KEY AUTO_INCREMENT,
    nama_alat VARCHAR(100) NOT NULL,
    jumlah_tersedia INT,
    kondisi VARCHAR(20),
    tgl_perawatan_terakhir DATE,
    id_instruktur INT,  
    FOREIGN KEY (id_instruktur) REFERENCES instruktur(id_instruktur)
);

CREATE TABLE transaksi_member (
    id_transaksi INT PRIMARY KEY AUTO_INCREMENT,
    id_anggota INT,
    id_jenis INT,
    tanggal_transaksi DATE,
    total_bayar DECIMAL(12,2),
    status_pembayaran VARCHAR(20),
    FOREIGN KEY (id_anggota) REFERENCES anggota(id_anggota),
    FOREIGN KEY (id_jenis) REFERENCES jenis_member(id_jenis)
);

CREATE TABLE transaksi_kehadiran (
    id_kehadiran INT PRIMARY KEY AUTO_INCREMENT,
    id_anggota INT,
    id_jadwal INT,
    tanggal_hadir DATE,
    waktu_hadir TIME,
    FOREIGN KEY (id_anggota) REFERENCES anggota(id_anggota),
    FOREIGN KEY (id_jadwal) REFERENCES jadwal_kelas(id_jadwal)
);

INSERT INTO anggota (nama_lengkap, email, telepon, tanggal_daftar, alamat) VALUES
('Budi Santoso', 'budi@email.com', '08123456789', '2025-01-10', 'Jl. Merdeka No.1'),
('Siti Aminah', 'siti@email.com', '08129876543', '2025-01-12', 'Jl. Sudirman No.2'),
('Ahmad Fauzi', 'ahmad@email.com', '08135557788', '2025-01-15', 'Jl. Gatot Subroto No.3'),
('Dewi Lestari', 'dewi@email.com', '08127773322', '2025-01-20', 'Jl. Pemuda No.4'),
('Rizki Ramadhan', 'rizki@email.com', '08136664455', '2025-02-01', 'Jl. Diponegoro No.5'),
('Citra Kirana', 'citra@email.com', '08124446677', '2025-02-05', 'Jl. Thamrin No.6'),
('Hendra Wijaya', 'hendra@email.com', '08139998811', '2025-02-10', 'Jl. Kuningan No.7'),
('Nadia Putri', 'nadia@email.com', '08122223344', '2025-02-14', 'Jl. Rasuna Said No.8'),
('Eko Prasetyo', 'eko@email.com', '08131112233', '2025-02-18', 'Jl. Mampang No.9'),
('Rina Kartika', 'rina@email.com', '08127778899', '2025-02-20', 'Jl. Prapanca No.10'),
('Agus Salim', 'agus@email.com', '08134445566', '2025-03-01', 'Jl. Antasari No.11');

INSERT INTO instruktur (nama_instruktur, spesialisasi, telepon, email) VALUES
('Andi Yoga', 'Yoga', '0811000111', 'andi@fit.com'),
('Bina Fitri', 'Zumba', '0811000222', 'bina@fit.com'),
('Cahya Wardhana', 'Body Combat', '0811000333', 'cahya@fit.com'),
('Dina Marlina', 'Pilates', '0811000444', 'dina@fit.com'),
('Eka Saputra', 'Strength Training', '0811000555', 'eka@fit.com'),
('Fanny Ginting', 'Cardio', '0811000666', 'fanny@fit.com'),
('Gilang Pramana', 'Muay Thai', '0811000777', 'gilang@fit.com'),
('Hesti Purnama', 'Aerobik', '0811000888', 'hesti@fit.com'),
('Irfan Hakim', 'Personal Trainer', '0811000999', 'irfan@fit.com'),
('Joko Susilo', 'Functional Fitness', '0811000101', 'joko@fit.com');

INSERT INTO jenis_member (nama_jenis, durasi_bulan, harga, fasilitas) VALUES
('Basic', 1, 350000, 'Akses alat, locker'),
('Silver', 3, 900000, 'Basic + 2 kelas grup/minggu'),
('Gold', 6, 1650000, 'Silver + free konsultasi'),
('Platinum', 12, 3000000, 'Gold + free suplemen & personal trainer 1x/bulan'),
('Daily Pass', 0, 50000, 'Harian, hanya alat'),
('Student Special', 3, 750000, 'Khusus mahasiswa'),
('Couple Basic', 1, 600000, '2 orang akses alat'),
('Couple Gold', 6, 1650000, 'Couple + kelas grup'),
('Corporate', 12, 2700000, 'Untuk karyawan perusahaan'),
('Trial', 0, 0, 'Pertama kali gratis 1x');

INSERT INTO jadwal_kelas (hari, jam_mulai, jam_selesai, nama_kelas, id_instruktur) VALUES
('Senin', '08:00', '09:00', 'Yoga Pagi', 1),
('Senin', '17:00', '18:00', 'Zumba', 2),
('Selasa', '07:00', '08:00', 'Body Combat', 3),
('Selasa', '18:00', '19:00', 'Pilates', 4),
('Rabu', '09:00', '10:00', 'Strength Training', 5),
('Rabu', '16:30', '17:30', 'Cardio Blast', 6),
('Kamis', '10:00', '11:00', 'Yoga Lanjutan', 1),
('Kamis', '19:00', '20:00', 'Muay Thai', 7),
('Jumat', '06:30', '07:30', 'Aerobik Pagi', 8),
('Sabtu', '08:00', '09:00', 'Functional Fitness', 10);

INSERT INTO peralatan_gym (nama_alat, jumlah_tersedia, kondisi, tgl_perawatan_terakhir, id_instruktur) VALUES
('Treadmill', 5, 'baik', '2025-02-28', 6),   
('Elliptical', 3, 'baik', '2025-02-15', 6),  
('Sepeda Statis', 4, 'baik', '2025-02-20', 6), 
('Dumbbell Set 1-10kg', 2, 'baik', '2025-01-10', 5), 
('Barbell 20kg', 3, 'perawatan', '2025-03-01', 5), 
('Leg Press Machine', 1, 'baik', '2025-02-25', 5), 
('Cable Crossover', 1, 'baik', '2025-02-14', 5), 
('Pull Up Bar', 2, 'baik', '2025-01-30', 10), 
('Matras Yoga', 10, 'baik', '2025-03-02', 1), 
('Medicine Ball', 6, 'rusak', '2025-02-10', 10); 

INSERT INTO transaksi_member (id_anggota, id_jenis, tanggal_transaksi, total_bayar, status_pembayaran) VALUES
(1, 1, '2025-01-10', 350000, 'lunas'),
(2, 2, '2025-01-12', 900000, 'lunas'),
(3, 3, '2025-01-15', 1650000, 'lunas'),
(4, 4, '2025-01-20', 3000000, 'lunas'),
(5, 1, '2025-02-01', 350000, 'lunas'),
(6, 2, '2025-02-05', 900000, 'lunas'),
(7, 3, '2025-02-10', 1650000, 'lunas'),
(8, 4, '2025-02-14', 3000000, 'lunas'),
(9, 5, '2025-02-18', 50000, 'lunas'),
(10, 6, '2025-02-20', 750000, 'lunas'),
(11, 7, '2025-03-01', 600000, 'pending'),
(1, 8, '2025-03-05', 1650000, 'lunas'),
(2, 9, '2025-03-06', 2700000, 'lunas'),
(3, 10, '2025-03-07', 0, 'lunas'),
(4, 5, '2025-03-08', 50000, 'lunas'),
(5, 6, '2025-03-09', 750000, 'lunas'),
(6, 7, '2025-03-10', 600000, 'pending'),
(7, 8, '2025-03-11', 1650000, 'lunas'),
(8, 9, '2025-03-12', 2700000, 'lunas'),
(9, 1, '2025-03-13', 350000, 'lunas');

INSERT INTO transaksi_kehadiran (id_anggota, id_jadwal, tanggal_hadir, waktu_hadir) VALUES
(1, 1, '2025-03-03', '08:05:00'),
(2, 2, '2025-03-03', '17:10:00'),
(3, 3, '2025-03-04', '07:02:00'),
(4, 4, '2025-03-04', '18:15:00'),
(5, 5, '2025-03-05', '09:00:00'),
(6, 6, '2025-03-05', '16:45:00'),
(7, 7, '2025-03-06', '10:05:00'),
(8, 8, '2025-03-06', '19:10:00'),
(9, 9, '2025-03-07', '06:40:00'),
(10, 10, '2025-03-08', '08:20:00'),
(1, 2, '2025-03-10', '17:00:00'),
(3, 5, '2025-03-12', '09:10:00'),
(5, 7, '2025-03-13', '10:00:00'),
(7, 1, '2025-03-17', '08:15:00'),
(9, 4, '2025-03-18', '18:00:00'),
(11, 3, '2025-03-20', '07:10:00'),
(2, 5, '2025-03-21', '09:05:00'),
(4, 8, '2025-03-22', '19:00:00'),
(6, 10, '2025-03-23', '08:10:00'),
(8, 1, '2025-03-24', '08:00:00');

SHOW TABLES;
DESCRIBE jadwal_kelas;
DESCRIBE transaksi_member;
DESCRIBE peralatan_gym;  

SELECT * FROM anggota;
SELECT * FROM instruktur;
SELECT * FROM jadwal_kelas;
SELECT * FROM jenis_member;
SELECT * FROM peralatan_gym;
SELECT * FROM transaksi_kehadiran;
SELECT * FROM transaksi_member;

UPDATE transaksi_member
SET status_pembayaran = 'lunas'
WHERE id_transaksi = 11;

SELECT * FROM transaksi_member;

DELETE FROM transaksi_kehadiran
WHERE id_kehadiran = 20;

SELECT * FROM transaksi_kehadiran;

SELECT 
    p.id_alat,
    p.nama_alat,
    p.jumlah_tersedia,
    p.kondisi,
    p.tgl_perawatan_terakhir,
    i.nama_instruktur AS penanggung_jawab,
    i.spesialisasi
FROM peralatan_gym p
JOIN instruktur i ON p.id_instruktur = i.id_instruktur
ORDER BY p.kondisi, p.nama_alat;

SELECT 
    p.nama_alat, 
    p.jumlah_tersedia, 
    p.kondisi, 
    p.tgl_perawatan_terakhir,
    i.nama_instruktur
FROM peralatan_gym p
JOIN instruktur i ON p.id_instruktur = i.id_instruktur
WHERE p.kondisi IN ('rusak', 'perawatan');

SELECT nama_jenis, harga
FROM jenis_member
WHERE harga =
(
    SELECT MAX(harga)
    FROM jenis_member
);

CREATE VIEW view_peralatan_lengkap AS
SELECT 
    p.id_alat,
    p.nama_alat,
    p.jumlah_tersedia,
    p.kondisi,
    p.tgl_perawatan_terakhir,
    i.nama_instruktur AS penanggung_jawab,
    i.spesialisasi AS spesialisasi_instruktur,
    CASE 
        WHEN p.kondisi = 'baik' THEN 'Siap Pakai'
        WHEN p.kondisi = 'perawatan' THEN 'Sedang Diperbaiki'
        WHEN p.kondisi = 'rusak' THEN 'Tidak Berfungsi'
        ELSE 'Tidak Diketahui'
    END AS status_pemakaian
FROM peralatan_gym p
JOIN instruktur i ON p.id_instruktur = i.id_instruktur;

CREATE VIEW view_transaksi_member AS
SELECT
    tm.id_transaksi,
    a.nama_lengkap,
    jm.nama_jenis,
    tm.tanggal_transaksi,
    tm.total_bayar,
    tm.status_pembayaran
FROM transaksi_member tm
JOIN anggota a
    ON tm.id_anggota = a.id_anggota
JOIN jenis_member jm
    ON tm.id_jenis = jm.id_jenis;

SELECT * FROM view_peralatan_lengkap;
SELECT * FROM view_transaksi_member;
