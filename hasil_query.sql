-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 22 Des 2026 pada 19.30
-- Versi server: 10.11.16-MariaDB
-- Versi PHP: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Basis data: `db_dapur_mbok_e`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `menu_hash`
--

CREATE TABLE `menu_hash` (
  `id` int(11) NOT NULL,
  `nama_menu` varchar(100) DEFAULT NULL,
  `kategori` varchar(50) DEFAULT NULL,
  `harga` int(11) DEFAULT NULL,
  `stok` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
PARTITION BY HASH (`id`)
PARTITIONS 4;

--
-- Dumping data untuk tabel `menu_hash`
--

INSERT INTO `menu_hash` (`id`, `nama_menu`, `kategori`, `harga`, `stok`) VALUES
(4, 'Sambal Terasi', 'Tambahan', 3000, 30),
(1, 'Nasi Goreng Mbok E', 'Makanan', 15000, 20),
(2, 'Ayam Penyet', 'Makanan', 18000, 15),
(3, 'Es Teh Manis', 'Minuman', 5000, 50);

-- --------------------------------------------------------

--
-- Struktur dari tabel `menu_list`
--

CREATE TABLE `menu_list` (
  `id` int(11) NOT NULL,
  `nama_menu` varchar(100) DEFAULT NULL,
  `kategori` varchar(50) NOT NULL,
  `harga` int(11) DEFAULT NULL,
  `stok` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
PARTITION BY LIST COLUMNS(`kategori`)
(
PARTITION pmakanan VALUES IN ('Makanan') ENGINE=InnoDB,
PARTITION pminuman VALUES IN ('Minuman') ENGINE=InnoDB,
PARTITION ptambahan VALUES IN ('Tambahan') ENGINE=InnoDB
);

--
-- Dumping data untuk tabel `menu_list`
--

INSERT INTO `menu_list` (`id`, `nama_menu`, `kategori`, `harga`, `stok`) VALUES
(1, 'Nasi Goreng Mbok E', 'Makanan', 15000, 20),
(2, 'Ayam Penyet', 'Makanan', 18000, 15),
(3, 'Es Teh Manis', 'Minuman', 5000, 50),
(4, 'Sambal Terasi', 'Tambahan', 3000, 30);

-- --------------------------------------------------------

--
-- Struktur dari tabel `pesanan_partisi`
--

CREATE TABLE `pesanan_partisi` (
  `id` int(11) NOT NULL,
  `nama_pelanggan` varchar(100) DEFAULT NULL,
  `menu_id` int(11) DEFAULT NULL,
  `jumlah` int(11) DEFAULT NULL,
  `total_harga` int(11) DEFAULT NULL,
  `tanggal_pesan` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
PARTITION BY RANGE (year(`tanggal_pesan`))
(
PARTITION p2023 VALUES LESS THAN (2024) ENGINE=InnoDB,
PARTITION p2024 VALUES LESS THAN (2025) ENGINE=InnoDB,
PARTITION p2025 VALUES LESS THAN (2026) ENGINE=InnoDB,
PARTITION p2026 VALUES LESS THAN MAXVALUE ENGINE=InnoDB
);

--
-- Dumping data untuk tabel `pesanan_partisi`
--

INSERT INTO `pesanan_partisi` (`id`, `nama_pelanggan`, `menu_id`, `jumlah`, `total_harga`, `tanggal_pesan`) VALUES
(1, 'Budi', 1, 2, 30000, '2023-05-10 10:00:00'),
(2, 'Siti', 2, 1, 18000, '2024-07-15 12:00:00'),
(3, 'Andi', 3, 3, 15000, '2025-02-20 18:00:00');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_admin`
--

CREATE TABLE `tbl_admin` (
  `Id_admin` int(11) NOT NULL,
  `Username` varchar(50) NOT NULL,
  `Password` varchar(50) NOT NULL,
  `Nama_lengkap` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_admin`
--

INSERT INTO `tbl_admin` (`Id_admin`, `Username`, `Password`, `Nama_lengkap`) VALUES
(1, 'mbok_e', 'rahasia123', 'Mbok E (Pemilik)');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_detail_pesanan`
--

CREATE TABLE `tbl_detail_pesanan` (
  `Id_detail` int(11) NOT NULL,
  `Id_pesanan` int(11) DEFAULT NULL,
  `Id_menu` int(11) DEFAULT NULL,
  `Jumlah` int(11) NOT NULL,
  `Subtotal` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_detail_pesanan`
--

INSERT INTO `tbl_detail_pesanan` (`Id_detail`, `Id_pesanan`, `Id_menu`, `Jumlah`, `Subtotal`) VALUES
(1, 1, 1, 2, 24000.00);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_menu`
--

CREATE TABLE `tbl_menu` (
  `Id_menu` int(11) NOT NULL,
  `Nama_menu` varchar(100) NOT NULL,
  `Harga` decimal(10,2) NOT NULL,
  `Stok` int(11) NOT NULL,
  `Kategori` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_menu`
--

INSERT INTO `tbl_menu` (`Id_menu`, `Nama_menu`, `Harga`, `Stok`, `Kategori`) VALUES
(1, 'Nasi Pecel', 12000.00, 50, 'Makanan'),
(2, 'Ayam Geprek', 17000.00, 30, 'Makanan'),
(3, 'Es Teh Manis', 4000.00, 100, 'Minuman');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_pelanggan`
--

CREATE TABLE `tbl_pelanggan` (
  `Id_pelanggan` int(11) NOT NULL,
  `Nama_pelanggan` varchar(100) NOT NULL,
  `No_hp` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_pelanggan`
--

INSERT INTO `tbl_pelanggan` (`Id_pelanggan`, `Nama_pelanggan`, `No_hp`) VALUES
(1, 'Budi Santoso', '081234567890'),
(2, 'Siti Aminah', '085712345678');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_pesanan`
--

CREATE TABLE `tbl_pesanan` (
  `Id_pesanan` int(11) NOT NULL,
  `Tanggal_pesanan` datetime DEFAULT current_timestamp(),
  `Id_admin` int(11) DEFAULT NULL,
  `Total_bayar` decimal(10,2) NOT NULL,
  `Status_pesanan` enum('Diproses','Selesai') DEFAULT 'Diproses'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_pesanan`
--

INSERT INTO `tbl_pesanan` (`Id_pesanan`, `Tanggal_pesanan`, `Id_admin`, `Total_bayar`, `Status_pesanan`) VALUES
(1, '2026-11-18 23:05:27', 1, 24000.00, 'Selesai');

--
-- Indeks untuk tabel yang dibuang
--

--
-- Indeks untuk tabel `menu_hash`
--
ALTER TABLE `menu_hash`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `menu_list`
--
ALTER TABLE `menu_list`
  ADD PRIMARY KEY (`id`,`kategori`);

--
-- Indeks untuk tabel `pesanan_partisi`
--
ALTER TABLE `pesanan_partisi`
  ADD PRIMARY KEY (`id`,`tanggal_pesan`);

--
-- Indeks untuk tabel `tbl_admin`
--
ALTER TABLE `tbl_admin`
  ADD PRIMARY KEY (`Id_admin`),
  ADD UNIQUE KEY `Username` (`Username`);

--
-- Indeks untuk tabel `tbl_detail_pesanan`
--
ALTER TABLE `tbl_detail_pesanan`
  ADD PRIMARY KEY (`Id_detail`),
  ADD KEY `Id_pesanan` (`Id_pesanan`),
  ADD KEY `Id_menu` (`Id_menu`);

--
-- Indeks untuk tabel `tbl_menu`
--
ALTER TABLE `tbl_menu`
  ADD PRIMARY KEY (`Id_menu`);

--
-- Indeks untuk tabel `tbl_pelanggan`
--
ALTER TABLE `tbl_pelanggan`
  ADD PRIMARY KEY (`Id_pelanggan`);

--
-- Indeks untuk tabel `tbl_pesanan`
--
ALTER TABLE `tbl_pesanan`
  ADD PRIMARY KEY (`Id_pesanan`),
  ADD KEY `Id_admin` (`Id_admin`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `tbl_admin`
--
ALTER TABLE `tbl_admin`
  MODIFY `Id_admin` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `tbl_detail_pesanan`
--
ALTER TABLE `tbl_detail_pesanan`
  MODIFY `Id_detail` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `tbl_menu`
--
ALTER TABLE `tbl_menu`
  MODIFY `Id_menu` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `tbl_pelanggan`
--
ALTER TABLE `tbl_pelanggan`
  MODIFY `Id_pelanggan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `tbl_pesanan`
--
ALTER TABLE `tbl_pesanan`
  MODIFY `Id_pesanan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `tbl_detail_pesanan`
--
ALTER TABLE `tbl_detail_pesanan`
  ADD CONSTRAINT `tbl_detail_pesanan_ibfk_1` FOREIGN KEY (`Id_pesanan`) REFERENCES `tbl_pesanan` (`Id_pesanan`),
  ADD CONSTRAINT `tbl_detail_pesanan_ibfk_2` FOREIGN KEY (`Id_menu`) REFERENCES `tbl_menu` (`Id_menu`);

--
-- Ketidakleluasaan untuk tabel `tbl_pesanan`
--
ALTER TABLE `tbl_pesanan`
  ADD CONSTRAINT `tbl_pesanan_ibfk_1` FOREIGN KEY (`Id_admin`) REFERENCES `tbl_admin` (`Id_admin`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
