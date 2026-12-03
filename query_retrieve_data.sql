-- ============================================================
-- QUERY 1: LOGIKA AND & OR
-- Aktivitas: Menampilkan kamar di lantai 1 dengan status 'Tersedia', atau kamar dengan harga di bawah Rp 1.200.000
-- ============================================================
SELECT * FROM kamar
WHERE (lantai = 1 AND status_kamar = 'Tersedia')
   OR harga_bulanan < 1200000;

-- ============================================================
-- QUERY 2: GROUP BY & ORDER BY
-- Aktivitas: Menghitung jumlah transaksi dan total uang masuk per metode pembayaran, diurutkan dari terbesar
-- ============================================================
SELECT metode_bayar, COUNT(id_pembayaran) AS jumlah_transaksi, SUM(jumlah_bayar) AS total_pemasukan
FROM pembayaran
GROUP BY metode_bayar
ORDER BY total_pemasukan DESC;

-- ============================================================
-- QUERY 3: MEMBUAT VIEW
-- Aktivitas: Membuat tabel virtual ringkasan keluhan penghuni agar admin mudah memantau masalah kamar
-- ============================================================
CREATE VIEW view_ringkasan_keluhan AS
SELECT kl.id_keluhan, p.nama_lengkap, km.nomor_kamar, km.lantai, kl.desk_masalah, kl.tgl_lapor, kl.status_keluhan
FROM keluhan kl
JOIN penghuni p ON kl.id_penghuni = p.id_penghuni
JOIN kamar km ON kl.nomor_kamar = km.nomor_kamar;

SELECT * FROM view_ringkasan_keluhan;

-- ============================================================
-- QUERY 4: INNER JOIN
-- Aktivitas: Menampilkan laporan lengkap penghuni, nomor kamar, status kontrak, tagihan, hingga pembayaran
-- ============================================================
SELECT p.nama_lengkap, km.nomor_kamar, ks.status_kontrak, tg.periode_bulan, tg.total_tagihan, pb.jumlah_bayar, pb.metode_bayar
FROM penghuni p
INNER JOIN kontrak_sewa ks ON p.id_penghuni = ks.id_penghuni
INNER JOIN kamar km ON ks.nomor_kamar = km.nomor_kamar
INNER JOIN tagihan tg ON ks.id_kontrak = tg.id_kontrak
INNER JOIN pembayaran pb ON tg.id_tagihan = pb.id_tagihan;

-- ============================================================
-- QUERY 5: LEFT JOIN
-- Aktivitas: Menampilkan seluruh data penghuni beserta data kontrak sewanya
-- ============================================================
SELECT p.id_penghuni, p.nama_lengkap, ks.id_kontrak, ks.nomor_kamar, ks.status_kontrak
FROM penghuni p
LEFT JOIN kontrak_sewa ks ON p.id_penghuni = ks.id_penghuni;

-- ============================================================
-- QUERY 6: RIGHT JOIN
-- Aktivitas: Menampilkan seluruh daftar kamar dan fasilitas yang terpasang di dalamnya
-- ============================================================
SELECT kf.id_fasilitas, kf.kondisi, km.nomor_kamar, km.lantai, km.status_kamar
FROM kamar_fasilitas kf
RIGHT JOIN kamar km ON kf.nomor_kamar = km.nomor_kamar;

-- ============================================================
-- QUERY 7: FULL JOIN (Simulasi di MySQL menggunakan UNION)
-- Aktivitas: Menggabungkan seluruh data penghuni dan seluruh data kontrak sewa secara menyeluruh
-- ============================================================
SELECT p.id_penghuni, p.nama_lengkap, ks.id_kontrak, ks.nomor_kamar
FROM penghuni p
LEFT JOIN kontrak_sewa ks ON p.id_penghuni = ks.id_penghuni
UNION
SELECT p.id_penghuni, p.nama_lengkap, ks.id_kontrak, ks.nomor_kamar
FROM penghuni p
RIGHT JOIN kontrak_sewa ks ON p.id_penghuni = ks.id_penghuni;
