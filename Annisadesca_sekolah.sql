CREATE DATABASE sekolah;
USE sekolah;
CREATE TABLE siswa (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    umur INT,
    jurusan VARCHAR(50)
);
CREATE TABLE nilai (
    id INT AUTO_INCREMENT PRIMARY KEY,
    siswa_id INT,
    mata_pelajaran VARCHAR(100),
    nilai INT,
    FOREIGN KEY (siswa_id) REFERENCES siswa(id)
);
INSERT INTO siswa (nama, umur, jurusan)
VALUES 
('Andi', 16, 'IPA'),
('Budi', 17, 'IPS'),
('Citra', 16, 'IPA'),
('Dewi', 17, 'Bahasa'),
('Eko', 16, 'IPS');

INSERT INTO nilai (siswa_id, mata_pelajaran, nilai)
VALUES
(1, 'Matematika', 85),
(1, 'Bahasa Inggris', 88),
(2, 'Matematika', 75),
(2, 'Bahasa Inggris', 90),
(3, 'Biologi', 80),
(4, 'Sejarah', 82),
(5, 'Ekonomi', 78);

-- Query menampilkan semua siswa
SELECT * FROM siswa;

-- Query menampilkan siswa jurusan IPA
SELECT nama FROM siswa WHERE jurusan = 'IPA';

-- Query rata-rata nilai siswa
SELECT siswa.nama, AVG(nilai.nilai) AS rata_nilai
FROM siswa
JOIN nilai ON siswa.id = nilai.siswa_id
GROUP BY siswa.nama;

-- Update jurusan siswa id=2
UPDATE siswa SET jurusan = 'Teknik' WHERE id = 2;
SELECT * FROM siswa WHERE id = 2;

-- Delete salah satu nilai
DELETE FROM nilai WHERE id = 1;
SELECT * FROM nilai;




