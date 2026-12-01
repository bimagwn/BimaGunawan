-- Ekspor lengkap database ramenku_db (struktur dan seluruh isi tabel) dari MySQL XAMPP.
-- Impor: phpMyAdmin tab Import, atau  mysql -u root < database/ramenku_db_lengkap.sql
-- Tabel pengguna hanya berisi akun contoh (sandi asli tidak diunggah).

CREATE DATABASE IF NOT EXISTS ramenku_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE ramenku_db;
SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS `bahan`;
CREATE TABLE `bahan` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nama` varchar(60) NOT NULL,
  `satuan` varchar(15) NOT NULL,
  `stok` decimal(12,2) NOT NULL DEFAULT 0.00,
  `stok_minimal` decimal(12,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nama` (`nama`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `bahan` VALUES (1,'Mi Ramen','porsi',47.00,10.00),(2,'Kaldu Ayam','ml',4100.00,1000.00),(3,'Telur','butir',40.00,10.00),(4,'Chashu','gram',1820.00,500.00),(5,'Daun Bawang','gram',285.00,100.00);
DROP TABLE IF EXISTS `menu`;
CREATE TABLE `menu` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nama` varchar(60) NOT NULL,
  `harga` decimal(12,2) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nama` (`nama`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `menu` VALUES (1,'Ramen Shoyu',28000.00),(2,'Ramen Pedas',30000.00),(3,'Telur Ajitama',6000.00);
DROP TABLE IF EXISTS `penjualan`;
CREATE TABLE `penjualan` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `waktu` datetime NOT NULL DEFAULT current_timestamp(),
  `total` decimal(14,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `penjualan` VALUES (1,'2026-11-13 08:55:23',84000.00);
DROP TABLE IF EXISTS `penjualan_item`;
CREATE TABLE `penjualan_item` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `penjualan_id` int(11) NOT NULL,
  `menu_id` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `harga_satuan` decimal(12,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `penjualan_id` (`penjualan_id`),
  KEY `menu_id` (`menu_id`),
  CONSTRAINT `penjualan_item_ibfk_1` FOREIGN KEY (`penjualan_id`) REFERENCES `penjualan` (`id`) ON DELETE CASCADE,
  CONSTRAINT `penjualan_item_ibfk_2` FOREIGN KEY (`menu_id`) REFERENCES `menu` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `penjualan_item` VALUES (1,1,1,3,28000.00);
DROP TABLE IF EXISTS `resep`;
CREATE TABLE `resep` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `menu_id` int(11) NOT NULL,
  `bahan_id` int(11) NOT NULL,
  `jumlah` decimal(12,2) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `menu_id` (`menu_id`,`bahan_id`),
  KEY `bahan_id` (`bahan_id`),
  CONSTRAINT `resep_ibfk_1` FOREIGN KEY (`menu_id`) REFERENCES `menu` (`id`) ON DELETE CASCADE,
  CONSTRAINT `resep_ibfk_2` FOREIGN KEY (`bahan_id`) REFERENCES `bahan` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `resep` VALUES (1,1,1,1.00),(2,1,2,300.00),(3,1,4,60.00),(4,1,5,5.00),(5,2,1,1.00),(6,2,2,300.00),(7,2,4,60.00),(8,3,3,1.00);
DROP TABLE IF EXISTS `pengguna`;
CREATE TABLE `pengguna` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(30) NOT NULL,
  `sandi` char(64) NOT NULL,
  `nama` varchar(60) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SET FOREIGN_KEY_CHECKS = 1;

-- Akun contoh untuk login (ganti sandinya setelah dipakai)
INSERT INTO pengguna (username, sandi, nama) VALUES ('admin', SHA2('admin123', 256), 'Administrator');
