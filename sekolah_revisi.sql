-- 1. Membuat Database
CREATE DATABASE sekolah;

-- 2. Membuat Tabel (gunakan koneksi ke database 'sekolah')
CREATE TABLE siswa (
    id SERIAL PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    umur INT,
    jurusan VARCHAR(100)
);

CREATE TABLE nilai (
    id SERIAL PRIMARY KEY,
    siswa_id INT REFERENCES siswa(id) ON DELETE CASCADE,
    mata_pelajaran VARCHAR(100),
    nilai INT
);

-- 3. Mengisi Data
INSERT INTO siswa (nama, umur, jurusan) VALUES
('Andi', 16, 'IPA'),
('Budi', 17, 'IPS'),
('Citra', 16, 'Bahasa'),
('Dewi', 17, 'IPA'),
('Eko', 18, 'IPS');

INSERT INTO nilai (siswa_id, mata_pelajaran, nilai) VALUES
(1, 'Matematika', 85),
(1, 'Fisika', 88),
(2, 'Bahasa Inggris', 90),
(3, 'Sejarah', 78),
(4, 'Biologi', 92),
(5, 'Ekonomi', 80),
(5, 'Sosiologi', 84);

-- 4. Query Data
-- a. Tampilkan semua siswa
SELECT * FROM siswa;

-- b. Tampilkan siswa dengan jurusan IPA
SELECT * FROM siswa WHERE jurusan = 'IPA';

-- c. Tampilkan nilai rata-rata tiap siswa
SELECT s.nama, AVG(n.nilai) AS rata_nilai
FROM siswa s
JOIN nilai n ON s.id = n.siswa_id
GROUP BY s.nama
ORDER BY rata_nilai DESC;

-- 5. Update dan Delete
-- Ganti jurusan Eko dari IPS ke IPA
UPDATE siswa SET jurusan = 'IPA' WHERE nama = 'Eko';

-- Hapus 1 data nilai (contoh id = 1)
DELETE FROM nilai WHERE id = 1;
