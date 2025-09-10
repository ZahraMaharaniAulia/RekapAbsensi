-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.30 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.1.0.6537
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for rekapabsensi
CREATE DATABASE IF NOT EXISTS `rekapabsensi` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `rekapabsensi`;

-- Dumping structure for table rekapabsensi.data_jabatan
CREATE TABLE IF NOT EXISTS `data_jabatan` (
  `id_jabatan` int NOT NULL AUTO_INCREMENT,
  `nama_jabatan` varchar(120) COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id_jabatan`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table rekapabsensi.data_jabatan: ~7 rows (approximately)
INSERT INTO `data_jabatan` (`id_jabatan`, `nama_jabatan`) VALUES
	(5, 'UNSUR PIMPINAN'),
	(6, 'BIDANG PIMPINAN'),
	(7, 'BIDANG INTELIJEN'),
	(8, 'BIDANG TINDAK PIDANA UMUM'),
	(9, 'BIDANG TINDAK PIDANA KHUSUS'),
	(10, 'BIDANG PERDATA DAN TATA USAHA NEGARA'),
	(11, 'BIDANG PENGAWASAN'),
	(12, 'BAGIAN TATA USAHA');

-- Dumping structure for table rekapabsensi.data_kehadiran
CREATE TABLE IF NOT EXISTS `data_kehadiran` (
  `id_kehadiran` int NOT NULL AUTO_INCREMENT,
  `bulan` varchar(15) COLLATE utf8mb4_general_ci NOT NULL,
  `nik` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `nama_pegawai` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `nama_jabatan` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `pangkat` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `cuti` int NOT NULL,
  `hadir` int NOT NULL,
  `pulang_cepat` int NOT NULL,
  `datang_telat` int NOT NULL,
  `sakit` int NOT NULL,
  `alpha` int NOT NULL,
  `ket` varchar(200) COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id_kehadiran`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table rekapabsensi.data_kehadiran: ~2 rows (approximately)
INSERT INTO `data_kehadiran` (`id_kehadiran`, `bulan`, `nik`, `nama_pegawai`, `nama_jabatan`, `pangkat`, `cuti`, `hadir`, `pulang_cepat`, `datang_telat`, `sakit`, `alpha`, `ket`) VALUES
	(1, '012021', '0987654321', 'Dodi', 'Staff Marketing', '', 0, 24, 0, 0, 0, 0, ''),
	(2, '012021', '123456789', 'Fauzi', 'Admin', '', 0, 22, 0, 0, 0, 1, '');

-- Dumping structure for table rekapabsensi.data_pangkat
CREATE TABLE IF NOT EXISTS `data_pangkat` (
  `id_pangkat` int NOT NULL AUTO_INCREMENT,
  `nama_pangkat` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id_pangkat`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

-- Dumping data for table rekapabsensi.data_pangkat: ~0 rows (approximately)
INSERT INTO `data_pangkat` (`id_pangkat`, `nama_pangkat`) VALUES
	(13, 'Golongan 1');

-- Dumping structure for table rekapabsensi.data_pegawai
CREATE TABLE IF NOT EXISTS `data_pegawai` (
  `id_pegawai` int NOT NULL AUTO_INCREMENT,
  `nik` varchar(16) COLLATE utf8mb4_general_ci NOT NULL,
  `nama_pegawai` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `username` varchar(120) COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(32) COLLATE utf8mb4_general_ci NOT NULL,
  `jenis_kelamin` varchar(15) COLLATE utf8mb4_general_ci NOT NULL,
  `jabatan` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `tanggal_masuk` date NOT NULL,
  `status` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `photo` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `hak_akses` int NOT NULL,
  PRIMARY KEY (`id_pegawai`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table rekapabsensi.data_pegawai: ~2 rows (approximately)
INSERT INTO `data_pegawai` (`id_pegawai`, `nik`, `nama_pegawai`, `username`, `password`, `jenis_kelamin`, `jabatan`, `tanggal_masuk`, `status`, `photo`, `hak_akses`) VALUES
	(2, '0987654321', 'Dodi', 'dodi', 'dc82a0e0107a31ba5d137a47ab09a26b', 'Laki-Laki', 'Staff Marketing', '2021-01-02', 'Karyawan Tidak Tetap', 'pegawai-210101-9847084dc8.png', 2),
	(4, '2616372', 'zahra', 'zahra', '01e50c681c0b05ff22686b3e0f7290d3', 'Perempuan', 'UNSUR PIMPINAN', '2024-02-12', 'Karyawan Tetap', 'pegawai-240212-64b6520452.jpeg', 1);

-- Dumping structure for table rekapabsensi.hak_akses
CREATE TABLE IF NOT EXISTS `hak_akses` (
  `id` int NOT NULL AUTO_INCREMENT,
  `keterangan` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `hak_akses` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table rekapabsensi.hak_akses: ~2 rows (approximately)
INSERT INTO `hak_akses` (`id`, `keterangan`, `hak_akses`) VALUES
	(1, 'admin', 1),
	(2, 'pegawai', 2);

-- Dumping structure for table rekapabsensi.potongan_gaji
CREATE TABLE IF NOT EXISTS `potongan_gaji` (
  `id` int NOT NULL AUTO_INCREMENT,
  `potongan` varchar(120) COLLATE utf8mb4_general_ci NOT NULL,
  `jml_potongan` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table rekapabsensi.potongan_gaji: ~2 rows (approximately)
INSERT INTO `potongan_gaji` (`id`, `potongan`, `jml_potongan`) VALUES
	(1, 'Alpha', 100000),
	(2, 'Sakit', 0);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
