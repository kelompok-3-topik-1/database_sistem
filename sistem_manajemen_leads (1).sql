-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 07, 2026 at 01:22 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sistem manajemen leads`
--
CREATE DATABASE IF NOT EXISTS `sistem manajemen leads` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `sistem manajemen leads`;

-- --------------------------------------------------------

--
-- Table structure for table `assignment`
--

CREATE TABLE `assignment` (
  `ID_assignment` varchar(10) NOT NULL,
  `ID_lead` varchar(10) DEFAULT NULL,
  `ID_user` varchar(10) DEFAULT NULL,
  `Assigned_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `assignment`
--

INSERT INTO `assignment` (`ID_assignment`, `ID_lead`, `ID_user`, `Assigned_at`) VALUES
('ASN001', 'LED001', 'USR002', '2025-06-02 08:30:00'),
('ASN002', 'LED002', 'USR003', '2025-06-02 09:00:00'),
('ASN003', 'LED003', 'USR004', '2025-06-03 10:15:00'),
('ASN004', 'LED004', 'USR005', '2025-06-03 11:00:00'),
('ASN005', 'LED005', 'USR006', '2025-06-04 08:45:00'),
('ASN006', 'LED006', 'USR007', '2025-06-04 09:30:00'),
('ASN007', 'LED007', 'USR002', '2025-06-05 10:00:00'),
('ASN008', 'LED008', 'USR003', '2025-06-05 11:30:00'),
('ASN009', 'LED009', 'USR004', '2025-06-06 08:00:00'),
('ASN010', 'LED010', 'USR005', '2025-06-06 09:15:00');

-- --------------------------------------------------------

--
-- Table structure for table `campaign`
--

CREATE TABLE `campaign` (
  `ID_campaign` varchar(10) NOT NULL,
  `Nama_camp` varchar(100) NOT NULL,
  `Source` varchar(100) DEFAULT NULL,
  `production_cost` decimal(12,2) DEFAULT NULL,
  `Start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `campaign`
--

INSERT INTO `campaign` (`ID_campaign`, `Nama_camp`, `Source`, `production_cost`, `Start_date`, `end_date`) VALUES
('CMP001', 'Summer Lead Blast 2025', 'Instagram + TikTok', 5000000.00, '2025-06-01', '2025-06-30'),
('CMP002', 'Mid Year Promo 2025', 'Facebook Ads', 3500000.00, '2025-07-01', '2025-07-31'),
('CMP003', 'Website Conversion Drive', 'Google Ads', 4500000.00, '2025-08-01', '2025-08-31'),
('CMP004', 'Product Awareness Campaign', 'LinkedIn + Email Marketing', 6000000.00, '2025-09-01', '2025-09-30'),
('CMP005', 'End Year Closing Deals', 'Instagram + WhatsApp Blast', 7000000.00, '2025-11-01', '2025-12-15');

-- --------------------------------------------------------

--
-- Table structure for table `campaign_leads`
--

CREATE TABLE `campaign_leads` (
  `Id` varchar(10) NOT NULL,
  `Id_lead` varchar(10) DEFAULT NULL,
  `Id_camp` varchar(10) DEFAULT NULL,
  `Funnel_position` varchar(50) DEFAULT NULL,
  `Source` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `campaign_leads`
--

INSERT INTO `campaign_leads` (`Id`, `Id_lead`, `Id_camp`, `Funnel_position`, `Source`) VALUES
('PIP001', 'LED001', 'CMP001', 'New', 'Instagram'),
('PIP002', 'LED002', 'CMP001', 'Contacted', 'TikTok'),
('PIP003', 'LED003', 'CMP001', 'Qualified', 'Instagram'),
('PIP004', 'LED004', 'CMP001', 'Proposal', 'TikTok'),
('PIP005', 'LED005', 'CMP001', 'New', 'Instagram'),
('PIP006', 'LED006', 'CMP001', 'Closed Won', 'TikTok'),
('PIP007', 'LED007', 'CMP001', 'Contacted', 'Instagram'),
('PIP008', 'LED008', 'CMP001', 'Qualified', 'TikTok'),
('PIP009', 'LED009', 'CMP001', 'New', 'Instagram'),
('PIP010', 'LED010', 'CMP001', 'Closed Lost', 'TikTok');

-- --------------------------------------------------------

--
-- Table structure for table `custom_fields`
--

CREATE TABLE `custom_fields` (
  `Id` varchar(10) NOT NULL,
  `Id_lead` varchar(10) DEFAULT NULL,
  `Field_name` varchar(100) DEFAULT NULL,
  `Value` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `leads`
--

CREATE TABLE `leads` (
  `ID_lead` varchar(10) NOT NULL,
  `Nama` varchar(100) NOT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `no_Whatsapp` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `leads`
--

INSERT INTO `leads` (`ID_lead`, `Nama`, `Email`, `no_Whatsapp`) VALUES
('LED001', 'Ahmad Zulkarnaen', 'ahmad.zulkarnaen@gmail.com', '08111234567'),
('LED002', 'Bintang Saputra', 'bintang.saputra@gmail.com', '08122345678'),
('LED003', 'Clara Maharani', 'clara.maharani@yahoo.com', '08133456789'),
('LED004', 'Doni Setiawan', 'doni.setiawan@gmail.com', '08144567890'),
('LED005', 'Elsa Permata', 'elsa.permata@gmail.com', '08155678901'),
('LED006', 'Fauzan Hakim', 'fauzan.hakim@outlook.com', '08166789012'),
('LED007', 'Gita Andini', 'gita.andini@gmail.com', '08177890123'),
('LED008', 'Hendra Kurniawan', 'hendra.kurniawan@gmail.com', '08188901234'),
('LED009', 'Indah Lestari', 'indah.lestari@gmail.com', '08199012345'),
('LED010', 'Joko Widiyanto', 'joko.widiyanto@gmail.com', '08110123456');

-- --------------------------------------------------------

--
-- Table structure for table `leads_tag`
--

CREATE TABLE `leads_tag` (
  `Id` varchar(10) NOT NULL,
  `Id_tag` varchar(10) DEFAULT NULL,
  `Id_leads` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `leads_tag`
--

INSERT INTO `leads_tag` (`Id`, `Id_tag`, `Id_leads`) VALUES
('LT001', 'TAG001', 'LED001'),
('LT002', 'TAG003', 'LED001'),
('LT003', 'TAG002', 'LED002'),
('LT005', 'TAG004', 'LED003'),
('LT006', 'TAG005', 'LED004');

-- --------------------------------------------------------

--
-- Table structure for table `login_logs`
--

CREATE TABLE `login_logs` (
  `ID_log` varchar(10) NOT NULL,
  `ID_user` varchar(10) NOT NULL,
  `Login_time` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `login_logs`
--

INSERT INTO `login_logs` (`ID_log`, `ID_user`, `Login_time`) VALUES
('LOG001', 'USR001', '2025-06-01 07:55:00'),
('LOG002', 'USR002', '2025-06-01 08:02:00'),
('LOG003', 'USR003', '2025-06-01 08:10:00'),
('LOG004', 'USR004', '2025-06-02 08:05:00'),
('LOG005', 'USR005', '2025-06-02 08:20:00'),
('LOG006', 'USR001', '2026-04-06 22:49:58'),
('LOG007', 'USR001', '2026-04-06 22:51:35'),
('LOG008', 'USR001', '2026-04-06 22:54:41'),
('LOG009', 'USR001', '2026-04-06 22:56:52'),
('LOG010', 'USR001', '2026-04-06 22:59:29');

-- --------------------------------------------------------

--
-- Table structure for table `registration_links`
--

CREATE TABLE `registration_links` (
  `Id_link` varchar(10) NOT NULL,
  `Link_token` varchar(255) NOT NULL,
  `Id_camp` varchar(10) DEFAULT NULL,
  `Generated_by` varchar(10) DEFAULT NULL,
  `Generated_time` datetime DEFAULT current_timestamp(),
  `Expired_time` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `registration_links`
--

INSERT INTO `registration_links` (`Id_link`, `Link_token`, `Id_camp`, `Generated_by`, `Generated_time`, `Expired_time`) VALUES
('TOK001', 'tok-a1b2c3d4-ig-001', 'CMP001', 'USR002', '2025-05-30 10:00:00', '2025-06-30 23:59:59'),
('TOK002', 'tok-e5f6g7h8-tt-002', 'CMP001', 'USR003', '2025-05-30 10:05:00', '2025-06-30 23:59:59'),
('TOK003', 'tok-i9j0k1l2-ig-003', 'CMP001', 'USR004', '2025-05-31 09:00:00', '2025-06-30 23:59:59'),
('TOK004', 'tok-m3n4o5p6-fb-004', 'CMP002', 'USR005', '2025-06-01 08:30:00', '2025-07-31 23:59:59'),
('TOK005', 'tok-q7r8s9t0-li-005', 'CMP003', 'USR006', '2025-06-02 09:15:00', '2025-08-31 23:59:59');

-- --------------------------------------------------------

--
-- Table structure for table `segmentasi`
--

CREATE TABLE `segmentasi` (
  `Id_seg` varchar(10) NOT NULL,
  `Seg_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `segmentasi`
--

INSERT INTO `segmentasi` (`Id_seg`, `Seg_name`) VALUES
('SEG001', 'Leads Aktif Instagram'),
('SEG002', 'Leads Berminat Tinggi'),
('SEG003', 'Leads Belum Difollow Up'),
('SEG004', 'Leads TikTok Fase Awal'),
('SEG005', 'Leads Siap Purchase');

-- --------------------------------------------------------

--
-- Table structure for table `seg_rule`
--

CREATE TABLE `seg_rule` (
  `Id_rule` varchar(10) NOT NULL,
  `Id_seg` varchar(10) DEFAULT NULL,
  `Field` varchar(100) DEFAULT NULL,
  `Logic` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `seg_rule`
--

INSERT INTO `seg_rule` (`Id_rule`, `Id_seg`, `Field`, `Logic`) VALUES
('SR001', 'SEG001', 'source', NULL),
('SR002', 'SEG001', 'funnel_position', 'IN (Awareness, Inter'),
('SR003', 'SEG002', 'label_tag', 'IN (Hot Lead, Sudah '),
('SR004', 'SEG002', 'funnel_position', 'IN (Intent, Purchase'),
('SR005', 'SEG003', 'label_tag', 'NOT IN (Follow Up, S'),
('SR006', 'SEG004', 'source', NULL),
('SR007', 'SEG004', 'funnel_position', NULL),
('SR008', 'SEG005', 'funnel_position', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tag`
--

CREATE TABLE `tag` (
  `Id_tag` varchar(10) NOT NULL,
  `Label_tag` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tag`
--

INSERT INTO `tag` (`Id_tag`, `Label_tag`) VALUES
('TAG002', 'Cold Lead'),
('TAG003', 'Follow Up'),
('TAG001', 'Hot Lead'),
('TAG005', 'Menunggu Keputusan'),
('TAG004', 'Sudah Demo');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `ID_user` varchar(10) NOT NULL,
  `Nama` varchar(100) NOT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `Role` varchar(100) DEFAULT NULL CHECK (`Role` = ('Admin' or 'Sales')),
  `Asal_perusahaan` varchar(100) NOT NULL,
  `password` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`ID_user`, `Nama`, `Email`, `Role`, `Asal_perusahaan`, `password`) VALUES
('USR001', 'Budi Santoso', 'budi.santoso@impal.id', 'admin', 'PT Impal Indonesia', 'budi256'),
('USR002', 'Rizky Pratama', 'rizky.pratama@impal.id', 'sales', 'PT Impal Indonesia', 'rizky123'),
('USR003', 'Dewi Rahayu', 'dewi.rahayu@impal.id', 'sales', 'PT Impal Indonesia', 'dewiAyu'),
('USR004', 'Andi Firmansyah', 'andi.firmansyah@impal.id', 'sales', 'PT Impal Indonesia', 'andi_Firmansyah'),
('USR005', 'Siti Nurhaliza', 'siti.nurhaliza@impal.id', 'sales', 'PT Impal Indonesia', 'siti_nur1'),
('USR006', 'Fajar Hidayat', 'fajar.hidayat@impal.id', 'sales', 'PT Impal Indonesia', 'fajar890'),
('USR007', 'Mega Wulandari', 'mega.wulandari@impal.id', 'sales', 'PT Impal Indonesia', 'megaKuningan');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `assignment`
--
ALTER TABLE `assignment`
  ADD PRIMARY KEY (`ID_assignment`),
  ADD KEY `fk_assignment_lead` (`ID_lead`),
  ADD KEY `fk_assignment_user` (`ID_user`);

--
-- Indexes for table `campaign`
--
ALTER TABLE `campaign`
  ADD PRIMARY KEY (`ID_campaign`);

--
-- Indexes for table `campaign_leads`
--
ALTER TABLE `campaign_leads`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `fk_cl_lead` (`Id_lead`),
  ADD KEY `fk_cl_campaign` (`Id_camp`);

--
-- Indexes for table `custom_fields`
--
ALTER TABLE `custom_fields`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `fk_cf_lead` (`Id_lead`);

--
-- Indexes for table `leads`
--
ALTER TABLE `leads`
  ADD PRIMARY KEY (`ID_lead`);

--
-- Indexes for table `leads_tag`
--
ALTER TABLE `leads_tag`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `fk_lt_tag` (`Id_tag`),
  ADD KEY `fk_lt_lead` (`Id_leads`);

--
-- Indexes for table `login_logs`
--
ALTER TABLE `login_logs`
  ADD PRIMARY KEY (`ID_log`),
  ADD KEY `fk_login_user` (`ID_user`);

--
-- Indexes for table `registration_links`
--
ALTER TABLE `registration_links`
  ADD PRIMARY KEY (`Id_link`),
  ADD UNIQUE KEY `Link_token` (`Link_token`),
  ADD KEY `fk_link_campaign` (`Id_camp`),
  ADD KEY `fk_link_user` (`Generated_by`);

--
-- Indexes for table `segmentasi`
--
ALTER TABLE `segmentasi`
  ADD PRIMARY KEY (`Id_seg`);

--
-- Indexes for table `seg_rule`
--
ALTER TABLE `seg_rule`
  ADD PRIMARY KEY (`Id_rule`),
  ADD KEY `fk_rule_segment` (`Id_seg`);

--
-- Indexes for table `tag`
--
ALTER TABLE `tag`
  ADD PRIMARY KEY (`Id_tag`),
  ADD UNIQUE KEY `Label_tag` (`Label_tag`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`ID_user`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `assignment`
--
ALTER TABLE `assignment`
  ADD CONSTRAINT `fk_assignment_lead` FOREIGN KEY (`ID_lead`) REFERENCES `leads` (`ID_lead`),
  ADD CONSTRAINT `fk_assignment_user` FOREIGN KEY (`ID_user`) REFERENCES `users` (`ID_user`);

--
-- Constraints for table `campaign_leads`
--
ALTER TABLE `campaign_leads`
  ADD CONSTRAINT `fk_cl_campaign` FOREIGN KEY (`Id_camp`) REFERENCES `campaign` (`ID_campaign`),
  ADD CONSTRAINT `fk_cl_lead` FOREIGN KEY (`Id_lead`) REFERENCES `leads` (`ID_lead`);

--
-- Constraints for table `custom_fields`
--
ALTER TABLE `custom_fields`
  ADD CONSTRAINT `fk_cf_lead` FOREIGN KEY (`Id_lead`) REFERENCES `leads` (`ID_lead`);

--
-- Constraints for table `leads_tag`
--
ALTER TABLE `leads_tag`
  ADD CONSTRAINT `fk_lt_lead` FOREIGN KEY (`Id_leads`) REFERENCES `leads` (`ID_lead`),
  ADD CONSTRAINT `fk_lt_tag` FOREIGN KEY (`Id_tag`) REFERENCES `tag` (`Id_tag`);

--
-- Constraints for table `login_logs`
--
ALTER TABLE `login_logs`
  ADD CONSTRAINT `fk_login_user` FOREIGN KEY (`ID_user`) REFERENCES `users` (`ID_user`);

--
-- Constraints for table `registration_links`
--
ALTER TABLE `registration_links`
  ADD CONSTRAINT `fk_link_campaign` FOREIGN KEY (`Id_camp`) REFERENCES `campaign` (`ID_campaign`),
  ADD CONSTRAINT `fk_link_user` FOREIGN KEY (`Generated_by`) REFERENCES `users` (`ID_user`);

--
-- Constraints for table `seg_rule`
--
ALTER TABLE `seg_rule`
  ADD CONSTRAINT `fk_rule_segment` FOREIGN KEY (`Id_seg`) REFERENCES `segmentasi` (`Id_seg`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
