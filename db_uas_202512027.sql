-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 26 Des 2026 pada 03.52
-- Versi server: 10.11.16-MariaDB
-- Versi PHP: 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Basis data: `db_uas_202512027`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `detail_servis`
--

CREATE TABLE `detail_servis` (
  `id_detail` int(11) NOT NULL,
  `id_servis` int(11) NOT NULL,
  `id_item` int(11) NOT NULL,
  `qty` int(11) NOT NULL DEFAULT 1,
  `subtotal` decimal(12,2) NOT NULL DEFAULT 0.00
) ;

--
-- Dumping data untuk tabel `detail_servis`
--

INSERT INTO `detail_servis` (`id_detail`, `id_servis`, `id_item`, `qty`, `subtotal`) VALUES
(1, 1, 1, 1, 65000.00),
(2, 1, 4, 1, 75000.00),
(3, 1, 5, 1, 110000.00),
(4, 2, 1, 1, 65000.00),
(5, 2, 5, 1, 110000.00),
(6, 3, 3, 1, 40000.00),
(7, 3, 6, 1, 55000.00),
(8, 4, 2, 1, 35000.00),
(9, 5, 1, 1, 65000.00),
(10, 6, 2, 1, 35000.00),
(11, 6, 4, 1, 75000.00);

-- --------------------------------------------------------

--
-- Struktur dari tabel `item_servis`
--

CREATE TABLE `item_servis` (
  `id_item` int(11) NOT NULL,
  `kode_item` varchar(20) NOT NULL,
  `nama_item` varchar(120) NOT NULL,
  `tipe` varchar(20) NOT NULL,
  `harga_satuan` decimal(12,2) NOT NULL DEFAULT 0.00,
  `stok` int(11) NOT NULL DEFAULT 0
) ;

--
-- Dumping data untuk tabel `item_servis`
--

INSERT INTO `item_servis` (`id_item`, `kode_item`, `nama_item`, `tipe`, `harga_satuan`, `stok`) VALUES
(1, 'JSA-01', 'Servis Ringan & Tune Up', 'jasa', 65000.00, 999),
(2, 'JSA-02', 'Ganti Oli & Pembersihan Filter', 'jasa', 35000.00, 999),
(3, 'JSA-03', 'Pembersihan Kampas Rem', 'jasa', 40000.00, 999),
(4, 'SPR-01', 'Oli Mesin 1L 10W-40', 'suku_cadang', 75000.00, 24),
(5, 'SPR-02', 'Busi Iridium', 'suku_cadang', 110000.00, 12),
(6, 'SPR-03', 'Kampas Rem Depan', 'suku_cadang', 55000.00, 6),
(7, 'SPR-04', 'Filter Udara', 'suku_cadang', 48000.00, 4);

-- --------------------------------------------------------

--
-- Struktur dari tabel `kendaraan`
--

CREATE TABLE `kendaraan` (
  `id_kendaraan` int(11) NOT NULL,
  `id_pelanggan` int(11) NOT NULL,
  `plat_nomor` varchar(15) NOT NULL,
  `merk` varchar(50) NOT NULL,
  `model` varchar(50) NOT NULL,
  `tahun` year(4) NOT NULL
) ;

--
-- Dumping data untuk tabel `kendaraan`
--

INSERT INTO `kendaraan` (`id_kendaraan`, `id_pelanggan`, `plat_nomor`, `merk`, `model`, `tahun`) VALUES
(1, 1, 'KT 2301 AB', 'Yamaha', 'Jupiter MX', '2012'),
(2, 2, 'KT 4812 CD', 'Honda', 'Vario 150', '2021'),
(3, 3, 'KT 7721 EF', 'Toyota', 'Avanza', '2019'),
(4, 4, 'KT 9014 GH', 'Honda', 'Beat', '2022'),
(5, 5, 'KT 3319 IJ', 'Suzuki', 'Ertiga', '2018'),
(6, 6, 'KT 6155 KL', 'Yamaha', 'NMAX', '2023');

-- --------------------------------------------------------

--
-- Struktur dari tabel `mekanik`
--

CREATE TABLE `mekanik` (
  `id_mekanik` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `spesialisasi` varchar(80) NOT NULL,
  `status_aktif` varchar(20) NOT NULL DEFAULT 'aktif'
) ;

--
-- Dumping data untuk tabel `mekanik`
--

INSERT INTO `mekanik` (`id_mekanik`, `nama`, `spesialisasi`, `status_aktif`) VALUES
(1, 'Hendra Saputra', 'Mesin & Karburator', 'aktif'),
(2, 'Fajar Pratama', 'Kelistrikan & Injeksi', 'aktif'),
(3, 'Dedi Kurniawan', 'Kaki-Kaki & Rem', 'aktif'),
(4, 'Rizky Maulidi', 'Tune Up Umum', 'cuti'),
(5, 'Taufik Hidayat', 'Servis Berkala', 'aktif');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pelanggan`
--

CREATE TABLE `pelanggan` (
  `id_pelanggan` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `no_hp` varchar(20) NOT NULL,
  `alamat` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `pelanggan`
--

INSERT INTO `pelanggan` (`id_pelanggan`, `nama`, `no_hp`, `alamat`) VALUES
(1, 'Budi Santoso', '08125501001', 'Jl. Ahmad Yani No. 12, Bontang'),
(2, 'Siti Rahma', '08125501002', 'Jl. Brigjen Katamso No. 7, Bontang'),
(3, 'Andi Wijaya', '08125501003', 'Jl. MT Haryono No. 25, Bontang'),
(4, 'Dewi Lestari', '08125501004', 'Jl. Pattimura No. 4, Bontang'),
(5, 'Rudi Hartono', '08125501005', 'Jl. Suprapto No. 19, Bontang'),
(6, 'Nurul Huda', '08125501006', 'Jl. Imam Bonjol No. 8, Bontang');

-- --------------------------------------------------------

--
-- Struktur dari tabel `transaksi_servis`
--

CREATE TABLE `transaksi_servis` (
  `id_servis` int(11) NOT NULL,
  `id_kendaraan` int(11) NOT NULL,
  `id_mekanik` int(11) DEFAULT NULL,
  `tanggal_masuk` datetime NOT NULL DEFAULT current_timestamp(),
  `keluhan` varchar(255) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'antre'
) ;

--
-- Dumping data untuk tabel `transaksi_servis`
--

INSERT INTO `transaksi_servis` (`id_servis`, `id_kendaraan`, `id_mekanik`, `tanggal_masuk`, `keluhan`, `status`) VALUES
(1, 1, 1, '2026-12-18 09:00:00', 'Tarikan berat di tanjakan & ganti oli', 'selesai'),
(2, 2, 2, '2026-12-19 10:30:00', 'Brebet saat gas awal', 'selesai'),
(3, 3, 3, '2026-12-20 13:15:00', 'Bunyi gesekan di rem depan', 'selesai'),
(4, 4, 5, '2026-12-21 08:45:00', 'Jadwal servis berkala', 'proses'),
(5, 5, 1, '2026-12-22 14:00:00', 'Getaran mesin meningkat', 'antre'),
(6, 6, 2, '2026-12-23 11:20:00', 'Cek kelistrikan & ganti oli', 'selesai');

-- --------------------------------------------------------

--
-- Stand-in struktur untuk tampilan `vw_item_terlaris`
-- (Lihat di bawah untuk tampilan aktual)
--
CREATE TABLE `vw_item_terlaris` (
`kode_item` varchar(20)
,`nama_item` varchar(120)
,`tipe` varchar(20)
,`total_terjual` decimal(32,0)
,`total_nilai` decimal(34,2)
);

--
-- Indeks untuk tabel yang dibuang
--

--
-- Indeks untuk tabel `detail_servis`
--
ALTER TABLE `detail_servis`
  ADD PRIMARY KEY (`id_detail`),
  ADD UNIQUE KEY `uq_detail_servis_item` (`id_servis`,`id_item`),
  ADD KEY `fk_detail_item` (`id_item`);

--
-- Indeks untuk tabel `item_servis`
--
ALTER TABLE `item_servis`
  ADD PRIMARY KEY (`id_item`),
  ADD UNIQUE KEY `kode_item` (`kode_item`);

--
-- Indeks untuk tabel `kendaraan`
--
ALTER TABLE `kendaraan`
  ADD PRIMARY KEY (`id_kendaraan`),
  ADD UNIQUE KEY `plat_nomor` (`plat_nomor`),
  ADD KEY `fk_kendaraan_pelanggan` (`id_pelanggan`);

--
-- Indeks untuk tabel `mekanik`
--
ALTER TABLE `mekanik`
  ADD PRIMARY KEY (`id_mekanik`);

--
-- Indeks untuk tabel `pelanggan`
--
ALTER TABLE `pelanggan`
  ADD PRIMARY KEY (`id_pelanggan`),
  ADD UNIQUE KEY `no_hp` (`no_hp`);

--
-- Indeks untuk tabel `transaksi_servis`
--
ALTER TABLE `transaksi_servis`
  ADD PRIMARY KEY (`id_servis`),
  ADD KEY `fk_servis_kendaraan` (`id_kendaraan`),
  ADD KEY `fk_servis_mekanik` (`id_mekanik`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `detail_servis`
--
ALTER TABLE `detail_servis`
  MODIFY `id_detail` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `item_servis`
--
ALTER TABLE `item_servis`
  MODIFY `id_item` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `kendaraan`
--
ALTER TABLE `kendaraan`
  MODIFY `id_kendaraan` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `mekanik`
--
ALTER TABLE `mekanik`
  MODIFY `id_mekanik` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `pelanggan`
--
ALTER TABLE `pelanggan`
  MODIFY `id_pelanggan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `transaksi_servis`
--
ALTER TABLE `transaksi_servis`
  MODIFY `id_servis` int(11) NOT NULL AUTO_INCREMENT;

-- --------------------------------------------------------

--
-- Struktur untuk view `vw_item_terlaris`
--
DROP TABLE IF EXISTS `vw_item_terlaris`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_item_terlaris`  AS SELECT `i`.`kode_item` AS `kode_item`, `i`.`nama_item` AS `nama_item`, `i`.`tipe` AS `tipe`, coalesce(sum(`ds`.`qty`),0) AS `total_terjual`, coalesce(sum(`ds`.`subtotal`),0) AS `total_nilai` FROM (`item_servis` `i` left join `detail_servis` `ds` on(`i`.`id_item` = `ds`.`id_item`)) GROUP BY `i`.`id_item`, `i`.`kode_item`, `i`.`nama_item`, `i`.`tipe` ;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `detail_servis`
--
ALTER TABLE `detail_servis`
  ADD CONSTRAINT `fk_detail_item` FOREIGN KEY (`id_item`) REFERENCES `item_servis` (`id_item`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_detail_servis` FOREIGN KEY (`id_servis`) REFERENCES `transaksi_servis` (`id_servis`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `kendaraan`
--
ALTER TABLE `kendaraan`
  ADD CONSTRAINT `fk_kendaraan_pelanggan` FOREIGN KEY (`id_pelanggan`) REFERENCES `pelanggan` (`id_pelanggan`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `transaksi_servis`
--
ALTER TABLE `transaksi_servis`
  ADD CONSTRAINT `fk_servis_kendaraan` FOREIGN KEY (`id_kendaraan`) REFERENCES `kendaraan` (`id_kendaraan`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_servis_mekanik` FOREIGN KEY (`id_mekanik`) REFERENCES `mekanik` (`id_mekanik`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
