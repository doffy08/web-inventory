-- phpMyAdmin SQL Dump
-- version 4.5.1
-- http://www.phpmyadmin.net
--
-- Host: 127.0.0.1
-- Generation Time: 07 Des 2024 pada 07.34
-- Versi Server: 10.1.19-MariaDB
-- PHP Version: 7.0.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ci_barang`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `barang`
--

CREATE TABLE `barang` (
  `id_barang` char(7) NOT NULL,
  `nama_barang` varchar(300) NOT NULL,
  `supp_id` varchar(50) NOT NULL,
  `stok` int(11) NOT NULL,
  `satuan_id` int(11) NOT NULL,
  `jenis_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data untuk tabel `barang`
--

INSERT INTO `barang` (`id_barang`, `nama_barang`, `supp_id`, `stok`, `satuan_id`, `jenis_id`) VALUES
('B001', 'Radio Rocket M5', 'Connect Media Network', 2, 1, 8),
('B002', 'Radio Rocket 5 AC Lite', 'Connect Media Network', 3, 1, 8),
('B003', 'Radio Rocket 5 AC PTMP', 'Connect Media Network', 2, 1, 8),
('B004', 'EzvizC6N Home Cam', 'Multi Data Palembang', 2, 1, 9),
('B005', 'DAHUA HACBIA21P IR', 'Multi Data Palembang', 2, 1, 9),
('B006', 'Air Fiber 5X', 'Sistem Aksesindo Perdana', 9, 1, 8),
('B007', 'Router RB1100X4', 'Multi Data Palembang', 1, 1, 8),
('B008', 'RouterRB1100 X2AH', 'Multi Data Palembang', 7, 1, 8),
('B009', 'Switch Linksys', 'Prima Multi Vision', 0, 1, 8),
('B010', 'Switch Cisco', 'Connect Media Network', 11, 1, 8),
('B011', 'POE Adaptor 24 0,5A', 'Connect Media Network', 3, 1, 8),
('B012', 'Router RB750GR3', 'Connect Media Networks', 0, 1, 8),
('B013', 'Router RB951UI-2ND', 'Multi Data Palembang', 14, 1, 8),
('B014', 'Panasonic Laser Print KX-MB1500CX', 'Sinergi Teknologi Internusa', 0, 1, 24),
('B015', 'Panasonic Digital Proprietary Telephone', 'Sistem Aksesindo Perdana', 0, 1, 24),
('B016', 'Panasonic BB-HCA3 AC Adaptor', 'Multi Data Palembang', 5, 1, 24),
('B017', 'Toshiba Dynadock V Universal USB Docking Station', 'Sinergi Teknologi Internusa', 4, 1, 24),
('B018', 'Wisenet Samsung Dome Security Camera', 'Prima Multi Vision', 5, 1, 9),
('B019', 'Wisenet Samsung IR Bullet Camera', 'Prima Multi Vision', 12, 1, 9),
('B020', 'Wisenet Samsung NVR QRN-810P', 'Prima Multi Vision', 1, 1, 9),
('B021', '3GWireless Broadband Router', 'Connect Media Networks', 0, 1, 8),
('B022', 'HPColorPrint Deskjet1010', 'Multi Data Palembang', 0, 1, 24),
('B023', 'UNION Stabilizer', 'Sinergi Tekno Internusa', 2, 1, 24),
('B024', 'Surge Protect Device', 'Prima Multi Vision', 0, 1, 19);

-- --------------------------------------------------------

--
-- Struktur dari tabel `barang_keluar`
--

CREATE TABLE `barang_keluar` (
  `id_barang_keluar` char(60) NOT NULL,
  `user_id` int(11) NOT NULL,
  `barang_id` char(7) NOT NULL,
  `jeniss_id` varchar(50) NOT NULL,
  `jumlah_keluar` int(11) NOT NULL,
  `tanggal_keluar` date NOT NULL,
  `keterangan` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Trigger `barang_keluar`
--
DELIMITER $$
CREATE TRIGGER `update_stok_keluar` BEFORE INSERT ON `barang_keluar` FOR EACH ROW UPDATE `barang` SET `barang`.`stok` = `barang`.`stok` - NEW.jumlah_keluar WHERE `barang`.`id_barang` = NEW.barang_id
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Struktur dari tabel `barang_masuk`
--

CREATE TABLE `barang_masuk` (
  `id_barang_masuk` char(18) NOT NULL,
  `supplier_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `barang_id` char(7) NOT NULL,
  `jeniss_id` varchar(50) NOT NULL,
  `jumlah_masuk` int(11) NOT NULL,
  `tanggal_masuk` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Trigger `barang_masuk`
--
DELIMITER $$
CREATE TRIGGER `update_stok_masuk` BEFORE INSERT ON `barang_masuk` FOR EACH ROW UPDATE `barang` SET `barang`.`stok` = `barang`.`stok` + NEW.jumlah_masuk WHERE `barang`.`id_barang` = NEW.barang_id
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Struktur dari tabel `harga`
--

CREATE TABLE `harga` (
  `id_harga` int(15) NOT NULL,
  `nm_barang` varchar(80) NOT NULL,
  `harga_barang` varchar(30) NOT NULL,
  `harga_modal` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `harga`
--

INSERT INTO `harga` (`id_harga`, `nm_barang`, `harga_barang`, `harga_modal`) VALUES
(30, 'EZVIZ C6N Smart Home Camera', '750.000', '600.000'),
(31, 'RB (RouterBoard) 1200', '550.000', '450.000'),
(32, 'Radio Rocket 5 AC PTMP', '175.000', '100.000'),
(33, 'EZVIZ C6N SmartHome Cam', '400.000', '300.000'),
(34, 'DAHUA IR Bullet HACBIA21P', '175.000', '120.000');

-- --------------------------------------------------------

--
-- Struktur dari tabel `jenis`
--

CREATE TABLE `jenis` (
  `id_jenis` int(11) NOT NULL,
  `nama_jenis` varchar(27) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data untuk tabel `jenis`
--

INSERT INTO `jenis` (`id_jenis`, `nama_jenis`) VALUES
(26, 'Audio System'),
(21, 'Baterai Aki'),
(18, 'Cartridge'),
(9, 'CCTV'),
(17, 'Controller System'),
(12, 'Fiber Optic'),
(24, 'Operational Device'),
(8, 'Perangkat Jaringan'),
(25, 'Perangkat Komunikasi'),
(19, 'Protection Device'),
(10, 'Security System'),
(14, 'Time Management Syst');

-- --------------------------------------------------------

--
-- Struktur dari tabel `satuan`
--

CREATE TABLE `satuan` (
  `id_satuan` int(11) NOT NULL,
  `nama_satuan` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data untuk tabel `satuan`
--

INSERT INTO `satuan` (`id_satuan`, `nama_satuan`) VALUES
(1, 'Unit'),
(2, 'Pack'),
(4, 'Kotak');

-- --------------------------------------------------------

--
-- Struktur dari tabel `supplier`
--

CREATE TABLE `supplier` (
  `id_supplier` int(11) NOT NULL,
  `nama_supplier` varchar(50) NOT NULL,
  `no_telp` varchar(16) NOT NULL,
  `tempat` varchar(50) NOT NULL,
  `mailing` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data untuk tabel `supplier`
--

INSERT INTO `supplier` (`id_supplier`, `nama_supplier`, `no_telp`, `tempat`, `mailing`) VALUES
(11, 'Multi Data Palembang', '081367101234', 'Palembang, Sumatra Selatan', 'info@mdp.co.id'),
(12, 'Connect Media Networks', '087723637298', 'Semarang, Jawa Tengah', 'semarang@connect-indo.co.id'),
(13, 'Sistem Aksesindo Perdana', '0216516318', 'Sunter, Jakarta Utara', 'aksesindo@cbn.net.id'),
(14, 'Sinergi Tekno Internusa', '02122305841', 'Jakarta Barat', 'info@sinergiteknologiinternusa'),
(15, 'Prima Multi Vision', '0216328117', 'Jakarta Pusat', 'info@primamultivision.co.id');

-- --------------------------------------------------------

--
-- Struktur dari tabel `user`
--

CREATE TABLE `user` (
  `id_user` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `no_telp` varchar(15) NOT NULL,
  `role` enum('gudang','admin') NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` int(11) NOT NULL,
  `foto` text NOT NULL,
  `is_active` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data untuk tabel `user`
--

INSERT INTO `user` (`id_user`, `username`, `email`, `no_telp`, `role`, `password`, `created_at`, `foto`, `is_active`) VALUES
(1, 'admin', 'admin@admin.com', '082254895188', 'admin', '$2a$12$53iiglHry7U4YO7VKYmpW.P6WUqoVzuUPiMsy9ILQ/mdo5Oar/ecu', 1684224125, '', 1),
(16, 'fahmi', 'mfahmi1204@gmail.com', '082254895188', 'gudang', '$2a$12$1iG9LFKUNcVR8E19EPaRbOjNBdCwfNgGyHhAOZk6rCSzznbjDOBzm', 1684224125, 'user.png', 1),
(17, 'juan', 'juan@gmail.com', '0836748483422', 'gudang', '$2y$10$ntaaoIlCfy7Zm.AGrlKVmu.MeOEtNj6FbpXVzjm2Berb0Iug0sxeO', 1687147787, '', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `barang`
--
ALTER TABLE `barang`
  ADD PRIMARY KEY (`id_barang`),
  ADD KEY `satuan_id` (`satuan_id`),
  ADD KEY `kategori_id` (`jenis_id`);

--
-- Indexes for table `barang_keluar`
--
ALTER TABLE `barang_keluar`
  ADD PRIMARY KEY (`id_barang_keluar`),
  ADD KEY `id_user` (`user_id`),
  ADD KEY `barang_id` (`barang_id`),
  ADD KEY `jeniss_id` (`jeniss_id`);

--
-- Indexes for table `barang_masuk`
--
ALTER TABLE `barang_masuk`
  ADD PRIMARY KEY (`id_barang_masuk`),
  ADD KEY `id_user` (`user_id`),
  ADD KEY `supplier_id` (`supplier_id`),
  ADD KEY `barang_id` (`barang_id`),
  ADD KEY `jeniss_id` (`jeniss_id`);

--
-- Indexes for table `harga`
--
ALTER TABLE `harga`
  ADD PRIMARY KEY (`id_harga`);

--
-- Indexes for table `jenis`
--
ALTER TABLE `jenis`
  ADD PRIMARY KEY (`id_jenis`),
  ADD KEY `nama_jenis` (`nama_jenis`);

--
-- Indexes for table `satuan`
--
ALTER TABLE `satuan`
  ADD PRIMARY KEY (`id_satuan`);

--
-- Indexes for table `supplier`
--
ALTER TABLE `supplier`
  ADD PRIMARY KEY (`id_supplier`),
  ADD UNIQUE KEY `no_telp` (`no_telp`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `harga`
--
ALTER TABLE `harga`
  MODIFY `id_harga` int(15) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;
--
-- AUTO_INCREMENT for table `jenis`
--
ALTER TABLE `jenis`
  MODIFY `id_jenis` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;
--
-- AUTO_INCREMENT for table `satuan`
--
ALTER TABLE `satuan`
  MODIFY `id_satuan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
--
-- AUTO_INCREMENT for table `supplier`
--
ALTER TABLE `supplier`
  MODIFY `id_supplier` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;
--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;
--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `barang`
--
ALTER TABLE `barang`
  ADD CONSTRAINT `barang_ibfk_1` FOREIGN KEY (`satuan_id`) REFERENCES `satuan` (`id_satuan`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `barang_ibfk_2` FOREIGN KEY (`jenis_id`) REFERENCES `jenis` (`id_jenis`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `barang_keluar`
--
ALTER TABLE `barang_keluar`
  ADD CONSTRAINT `barang_keluar_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id_user`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `barang_keluar_ibfk_2` FOREIGN KEY (`barang_id`) REFERENCES `barang` (`id_barang`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `barang_masuk`
--
ALTER TABLE `barang_masuk`
  ADD CONSTRAINT `barang_masuk_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id_user`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `barang_masuk_ibfk_2` FOREIGN KEY (`supplier_id`) REFERENCES `supplier` (`id_supplier`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `barang_masuk_ibfk_3` FOREIGN KEY (`barang_id`) REFERENCES `barang` (`id_barang`) ON DELETE CASCADE ON UPDATE CASCADE;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
