-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Lis 23, 2026 at 08:32 AM
-- Wersja serwera: 10.4.32-MariaDB
-- Wersja PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `firma`
--

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `pracownicy`
--

CREATE TABLE `pracownicy` (
  `id` int(11) NOT NULL,
  `imie` varchar(50) NOT NULL,
  `nazwisko` varchar(70) NOT NULL,
  `nr_tel` varchar(20) DEFAULT NULL,
  `adres` varchar(150) DEFAULT NULL,
  `rodzaj_umowy` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pracownicy`
--

INSERT INTO `pracownicy` (`id`, `imie`, `nazwisko`, `nr_tel`, `adres`, `rodzaj_umowy`) VALUES
(1, 'Jan', 'Kowalski', '500100200', 'Poznań, ul. Polna 12', 'Umowa o pracę'),
(2, 'Anna', 'Nowak', '501200300', 'Poznań, ul. Leśna 8', 'Umowa zlecenie'),
(3, 'Piotr', 'Wiśniewski', '502300400', 'Gniezno, ul. Krótka 5', 'Umowa o pracę'),
(4, 'Katarzyna', 'Wójcik', '503400500', 'Września, ul. Ogrodowa 14', 'Umowa o dzieło'),
(5, 'Michał', 'Kamiński', '504500600', 'Poznań, ul. Długa 21', 'Umowa o pracę'),
(6, 'Magdalena', 'Lewandowska', '505600700', 'Swarzędz, ul. Kwiatowa 3', 'Umowa zlecenie'),
(7, 'Tomasz', 'Zieliński', '506700800', 'Kalisz, ul. Szkolna 10', 'Umowa o pracę'),
(8, 'Agnieszka', 'Szymańska', '507800900', 'Poznań, ul. Lipowa 7', 'Umowa o dzieło'),
(9, 'Paweł', 'Woźniak', '508900100', 'Konin, ul. Jasna 19', 'Umowa o pracę'),
(10, 'Monika', 'Dąbrowska', '509100200', 'Poznań, ul. Słoneczna 4', 'Umowa zlecenie'),
(11, 'seba', 'mich', '999999', 'Rynek jeżycki 1', 'Umowa zlecenie'),
(12, '', '', '', '', ''),
(13, '', '', '', '', ''),
(14, '', '', '', '', ''),
(15, '', '', '', '', ''),
(16, '', '', '', '', ''),
(17, '', '', '', '', ''),
(18, '', '', '', '', ''),
(19, '', '', '', '', ''),
(20, '', '', '', '', ''),
(21, '', '', '', '', ''),
(22, '', '', '', '', ''),
(23, '', '', '', '', '');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `umowy`
--

CREATE TABLE `umowy` (
  `id_umowy` int(11) NOT NULL,
  `id_pracownika` int(11) NOT NULL,
  `data_rozpoczecia` date NOT NULL,
  `data_zakonczenia` date DEFAULT NULL,
  `rodzaj_umowy` varchar(50) NOT NULL,
  `stawka` decimal(10,2) NOT NULL,
  `jednostka_stawki` varchar(20) DEFAULT 'miesięcznie',
  `wymiar_etatu` decimal(3,2) DEFAULT NULL,
  `stanowisko` varchar(100) DEFAULT NULL,
  `status` varchar(30) DEFAULT 'Aktywna'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `umowy`
--

INSERT INTO `umowy` (`id_umowy`, `id_pracownika`, `data_rozpoczecia`, `data_zakonczenia`, `rodzaj_umowy`, `stawka`, `jednostka_stawki`, `wymiar_etatu`, `stanowisko`, `status`) VALUES
(1, 1, '2024-01-01', '2027-12-31', 'Umowa o pracę', 6500.00, 'miesięcznie', 1.00, 'Kierownik', 'Aktywna'),
(2, 2, '2025-03-01', '2026-12-31', 'Umowa zlecenie', 35.00, 'godzinowo', NULL, 'Recepcjonistka', 'Aktywna'),
(3, 3, '2023-06-01', '2027-05-31', 'Umowa o pracę', 5800.00, 'miesięcznie', 1.00, 'Magazynier', 'Aktywna'),
(4, 4, '2025-01-15', '2025-06-15', 'Umowa o dzieło', 4500.00, 'za dzieło', NULL, 'Grafik', 'Zakończona'),
(5, 5, '2024-09-01', '2027-08-31', 'Umowa o pracę', 7200.00, 'miesięcznie', 1.00, 'Programista', 'Aktywna'),
(6, 6, '2025-05-01', '2026-11-30', 'Umowa zlecenie', 32.00, 'godzinowo', NULL, 'Pracownik biurowy', 'Aktywna'),
(7, 7, '2023-02-01', '2027-01-31', 'Umowa o pracę', 6100.00, 'miesięcznie', 1.00, 'Księgowy', 'Aktywna'),
(8, 8, '2025-07-01', '2025-12-31', 'Umowa o dzieło', 5200.00, 'za dzieło', NULL, 'Fotograf', 'Zakończona'),
(9, 9, '2024-04-01', '2027-03-31', 'Umowa o pracę', 5900.00, 'miesięcznie', 1.00, 'Logistyk', 'Aktywna'),
(10, 10, '2025-02-01', '2026-12-31', 'Umowa zlecenie', 34.00, 'godzinowo', NULL, 'Asystentka', 'Aktywna');

--
-- Indeksy dla zrzutów tabel
--

--
-- Indeksy dla tabeli `pracownicy`
--
ALTER TABLE `pracownicy`
  ADD PRIMARY KEY (`id`);

--
-- Indeksy dla tabeli `umowy`
--
ALTER TABLE `umowy`
  ADD PRIMARY KEY (`id_umowy`),
  ADD KEY `id_pracownika` (`id_pracownika`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `pracownicy`
--
ALTER TABLE `pracownicy`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `umowy`
--
ALTER TABLE `umowy`
  MODIFY `id_umowy` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `umowy`
--
ALTER TABLE `umowy`
  ADD CONSTRAINT `umowy_ibfk_1` FOREIGN KEY (`id_pracownika`) REFERENCES `pracownicy` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
