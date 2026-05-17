-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: May 17, 2026 at 02:03 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `booksales_api`
--

-- --------------------------------------------------------

--
-- Table structure for table `authors`
--

CREATE TABLE `authors` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `photo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bio` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `authors`
--

INSERT INTO `authors` (`id`, `name`, `photo`, `bio`, `created_at`, `updated_at`) VALUES
(1, 'Leila S. Chudori', 'leila.jpg', 'Seorang sastrawan dan jurnalis paling berpengaruh di Indonesia. Ia dikenal karena kemampuannya merajut fakta sejarah yang kelam ke dalam narasi fiksi yang emosional dan mendalam.', '2026-04-29 00:59:20', '2026-04-29 00:59:20'),
(2, 'Pramoedya Ananta Toer', 'pram.jpg', 'sastrawan Indonesia yang paling berpengaruh di Asia, Ia dikenal karena karya-karyanya yang mendalam mengenai sejarah kolonial, perjuangan kemerdekaan, dan kritik terhadap otoritarianisme.', '2026-04-29 00:59:20', '2026-04-29 00:59:20'),
(3, 'Fyodor Dostoevsky ', 'fyodor.jpg', 'Sastrawan terkenal asal Rusia yang karyanya mengeksplorasi kedalaman psikologi manusia, iman, dan eksistensialisme. ia sering menulis tentang penderitaan manusia di bawah tekanan sistem politik dan sosial.', '2026-04-29 00:59:20', '2026-04-29 00:59:20'),
(4, 'Edgar Allan Poe', 'poe.jpg', 'penulis, penyair, dan kritikus sastra Amerika yang dikenal dengan genre cerita detektif ', '2026-04-29 00:59:20', '2026-04-29 00:59:20'),
(5, 'Tere Liye', 'tere.jpg', 'Ia adalah salah satu penulis paling produktif dan populer saat ini dengan gaya bahasa yang sederhana namun sangat imajinatif. ', '2026-04-29 00:59:20', '2026-04-29 00:59:20'),
(7, 'J. S. Khairen', 'jskhairen.jpg', 'Seorang penulis asal Indonesia', '2026-05-04 02:35:06', '2026-05-06 01:29:16'),
(9, 'Keigo Higashino', 'keigo.jpg', 'Penulis fiksi dan misteri terkemuka asal Jepang', '2026-05-14 07:07:51', '2026-05-14 07:07:51'),
(10, 'Akiyoshi Rikako', 'akiyosi.jpg', 'Penulis fiksi dan misteri terkemuka asal Jepang, karya populernya berjudul \"Girls In The Dark\"', '2026-05-14 07:09:28', '2026-05-14 07:09:28');

-- --------------------------------------------------------

--
-- Table structure for table `books`
--

CREATE TABLE `books` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` int NOT NULL,
  `stock` int NOT NULL,
  `cover_photo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `genre_id` bigint UNSIGNED NOT NULL,
  `author_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `books`
--

INSERT INTO `books` (`id`, `title`, `description`, `price`, `stock`, `cover_photo`, `genre_id`, `author_id`, `created_at`, `updated_at`) VALUES
(1, 'Bumi Manusia', 'Bumi Manusia adalah sebuah novel fiksi dengan genre drama history yang memiliki setting di kehidupan periode penjajahan Belanda. Dalam buku ini, dikisahkan pula kehidupan seorang pemuda Pribumi bernama Minke. Minke bersekolah di H.B.S atau Hogere Burgerschool, yaitu setingkat dengan Sekolah Menengah Akhir (SMA) dan hanya diperuntukan bagi orang Eropa, Belanda, dan Elite Pribumi.\r\n\r\nPram menggambarkan sebuah adegan antara Minke dengan ayahnya yang sangat sentimentil: Aku mengangkat sembah sebagaimana biasa aku lihat dilakukan punggawa terhadap kakekku dan nenekku dan orangtuaku, waktu lebaran. Dan yang sekarang tak juga kuturunkan sebelum Bupati itu duduk enak di tempatnya. Dalam mengangkat sembah serasa hilang seluruh ilmu dan pengetahuan yang kupelajari tahun demi tahun belakangan ini. Hilang indahnya dunia sebagaimana dijanjikan oleh kemajuan ilmu .... Sembah pengagungan pada leluhur dan pembesar melalui perendahan dan penghinaan diri! Sampai sedatar tanah kalau mungkin! Uh, anak-cucuku tak kurelakan menjalani kehinaan ini.\r\n\r\n\"Kita kalah, Ma,\" bisikku.\r\n\r\n\"Kita telah melawan, Nak, Nyo, sebaik-baiknya, sehormat-hormatnya.\"', 112000, 491, 'bumi_manusia.jpg', 4, 2, '2026-04-29 00:59:20', '2026-05-14 06:44:15'),
(2, 'Crime and Punishment', 'Raskolnikov, seorang mantan mahasiswa yang miskin dan putus asa, berkelana melintasi permukiman kumuh di St. Petersburg dan melakukan pembunuhan tanpa alasan yang jelas tanpa rasa penyesalan atau penyesalan. Ia membayangkan dirinya sebagai seorang tokoh besar, seorang Napoleon: bertindak demi tujuan yang lebih luhur di luar hukum moral konvensional. Namun, saat ia memulai permainan kucing-dan-tikus yang berbahaya dengan Porfiry, seorang detektif yang curiga, Raskolnikov dikejar oleh suara hati nuraninya yang semakin kuat dan merasakan jerat rasa bersalahnya sendiri semakin mengencang di lehernya. Hanya Sonya, seorang pelacur yang tertindas, yang dapat menawarkan kesempatan untuk penebusan. Saat penyelidikan dan persidangan yang berlangsung mengungkap identitas sebenarnya sang pembunuh, mahakarya gelap Dostoyevsky ini menggambarkan dunia di mana batas antara ketidakbersalahan dan korupsi, kebaikan dan kejahatan, kabur, dan keyakinan setiap orang terhadap kemanusiaan diuji.', 115000, 490, 'crime.jpg', 5, 3, '2026-04-29 00:59:20', '2026-05-13 06:43:20'),
(3, 'The Black Cat', 'The tale centers on two matters, a black cat and the deterioration of a man. The man is one who enjoyed family life with his wife and numerous pets, but then he changed radically for the worse. The story is often compared to \"The Tell-Tale Heart\" because of the profound psychological elements these two works share. \"The Black Cat\" is a story you will never forget.', 99000, 600, 'blackcat.jpg', 5, 4, '2026-04-29 00:59:20', '2026-04-29 00:59:20'),
(4, 'Bumi Series', 'Namaku Raib, usiaku 15 tahun, kelas sepuluh. Aku anak perempuan seperti kalian, adik-adik kalian, tetangga kalian. Aku punya dua kucing, namanya si Putih dan si Hitam. Mama dan papaku menyenangkan. Guru-guru di sekolahku seru. Teman-temanku baik dan kompak.\r\n\r\nAku sama seperti remaja kebanyakan, kecuali satu hal. Sesuatu yang kusimpan sendiri sejak kecil. Sesuatu yang menakjubkan.', 78000, 400, 'bumi.jpg', 3, 5, '2026-04-29 00:59:20', '2026-04-29 00:59:20'),
(5, 'Laut Bercerita', 'Jakarta, Maret 1998\r\n\r\nDi sebuah senja, di sebuah rumah susun di Jakarta, mahasiswa bernama Biru Laut disergap empat lelaki tak dikenal. Bersama kawan-kawannya, Daniel Tumbuan, Sunu Dyantoro, Alex Perazon, dia dibawa ke sebuah tempat yang tak dikenal. Berbulan-bulan mereka disekap, diinterogasi, dipukul, ditendang, digantung, dan disetrum agar bersedia menjawab satu pertanyaan penting: siapakah yang berdiri di balik gerakan aktivis dan mahasiswa saat itu.\r\n\r\nJakarta, Juni 1998\r\n\r\nKeluarga Arya Wibisono, seperti biasa, pada hari Minggu sore memasak bersama, menyediakan makanan kesukaan Biru Laut. Sang ayah akan meletakkan satu piring untuk dirinya, satu piring untuk sang ibu, satu piring untuk Biru Laut, dan satu piring untuk si bungsu Asmara Jati. Mereka duduk menanti dan menanti. Tapi Biru Laut tak kunjung muncul.\r\n\r\nJakarta, 2000\r\n\r\nAsmara Jati, adik Biru Laut, beserta Tim Komisi Orang Hilang yang dipimpin Aswin Pradana mencoba mencari jejak mereka yang hilang serta merekam dan mempelajari testimoni mereka yang kembali. Anjani, kekasih Laut, para orangtua dan istri aktivis yang hilang menuntut kejelasan tentang anggota keluarga mereka. Sementara Biru Laut, dari dasar laut yang sunyi bercerita kepada kita, kepada dunia tentang apa yang terjadi pada dirinya dan kawan-kawannya.\r\n\r\nLaut Bercerita, novel terbaru Leila S. Chudori, bertutur tentang kisah keluarga yang kehilangan, sekumpulan sahabat yang merasakan kekosongan di dada, sekelompok orang yang gemar menyiksa dan lancar berkhianat, sejumlah keluarga yang mencari kejelasan akan anaknya, dan tentang cinta yang tak akan luntur.', 168000, 1299, 'lautbercerita.jpg', 1, 1, '2026-04-29 00:59:20', '2026-05-13 06:38:03'),
(9, 'Pulang', 'Paris, Mei 1968.\r\nKetika gerakan mahasiswa berkecamuk di Paris, Dimas Suryo, seorang eksil\r\npolitik Indonesia, bertemu Vivienne Deveraux, mahasiswa yang ikut de-\r\nmonstrasi melawan pemerintah Prancis. Pada saat yang sama, Dimas me-\r\nnerima kabar dari Jakarta: Hananto Prawiro, sahabatnya, ditangkap tentara\r\ndan dinyatakan tewas.\r\n\r\nDi tengah kesibukan mengelola Restoran Tanah Air di Paris, Dimas bersama tiga kawannya—Nugroho, Tjai, dan Risjaf—terus-menerus dikejar rasa bersalah karena kawan-kawannya di Indonesia dikejar, ditembak, atau menghilang begitu saja dalam perburuan peristiwa 30 September. Apalagi dia tak bisa melupakan Surti Anandari—isteri Hananto—yang bersama ketiga anaknya berbulan-bulan diinterogasi tentara.\r\n\r\nJakarta, Mei 1998.\r\nLintang Utara, puteri Dimas dari perkawinan dengan Vivienne Deveraux, akhirnya berhasil memperoleh visa masuk Indonesia untuk merekam pengalaman keluarga korban tragedi 30 September sebagai tugas akhir kuliahnya. Apa yang terkuak oleh Lintang bukan sekadar masa lalu ayahnya dengan Surti Anandari, tetapi juga bagaimana sejarah paling berdarah di negerinya mempunyai kaitan dengan Ayah dan kawan-kawan ayahnya. Bersama Segara Alam, putera Hananto, Lintang menjadi saksi mata apa yang kemudian menjadi kerusuhan terbesar dalam sejarah Indonesia: kerusuhan Mei 1998 dan jatuhnya Presiden Indonesia yang sudah berkuasa selama 32 tahun.\r\n\r\nPulang adalah sebuah drama keluarga, persahabatan, cinta, dan pengkhianatan berlatar belakang tiga peristiwa bersejarah: Indonesia 30 September 1965, Prancis Mei 1968, dan Indonesia Mei 1998.', 85000, 998, 'pulang.jpg', 4, 1, '2026-05-13 06:23:37', '2026-05-13 23:18:46'),
(10, 'Namaku Alam', 'Inilah yang kubayangkan detik-detik terakhir Bapak:\r\n\r\n18 Mei 1970.\r\n\r\nHari gelap. Langit berwarna hitam dengan garis ungu. Bulan bersembunyi di balik ranting pohon randu. Sekumpulan burung nasar bertengger di pagar kawat. Mereka mencium aroma manusia yang nyaris jadi mayat bercampur bau mesiu. Terdengar lolongan anjing berkepanjangan. Empat orang berbaris rapi, masing-masing berdiri dengan senapan yang diarahkan kepada Bapak. Hanya satu senapan berisi peluru mematikan. Selebihnya, peluru karet. Tak satu pun di antara keempat lelaki itu tahu siapa yang kelak menghentikan hidup Bapak.\r\n\r\n__\r\n\r\nPada usianya yang ke-33 tahun, Segara Alam menjenguk kembali masa kecilnya hingga dewasa. Semua peristiwa tertanam dengan kuat. Karena memiliki photographic memory, Alam ingat pertama kali dia ditodong senapan oleh seorang lelaki dewasa ketika masih berusia tiga tahun; pertama kali sepupunya mencercanya sebagai anak ‘pengkhianat negara’; pertama kali Alam berkelahi dengan seorang anak pengusaha besar yang menguasai sekolah; dan pertama kali dia jatuh cinta.', 120000, 795, 'alam.png', 1, 1, '2026-05-13 06:25:02', '2026-05-13 23:34:36'),
(11, 'Bungkam Suara', 'Ini adalah Hari Bebas Bicara di Negara Kesatuan Adat Lawaknesia (NAKAL). Siapa saja boleh berbicara secara gamblang, terang-terangan, tanpa takut akan konsekuensi hukum. Setiap warga negara berhak berbicara: membongkar kejahatan, membeberkan penipuan, mengungkapkan keburukan. Tujuannya, agar tercapai keadilan untuk seluruh rakyat.\r\n\r\nNamun, kawan, tujuan mulia ini berubah menjadi awan hitam. Jutaan aib terbongkar. Jutaan fitnah tersebar. Jutaan kebencian dan perundungan mengakar.\r\n\r\nRakyat berkelahi dengan rakyat. Tetangga dengan tetangga. Murid dengan guru. Karyawan dengan atasan. Anak dengan orangtua. Sahabat dengan sahabat. Kekasih dengan kekasih. Ucapan orang terdekat merobek dinding tiap rumah.\r\n\r\nIni adalah Hari Bebas Bicara. Setiap dendam, setiap benci, setiap amarah, lepas berkeliaran. Namun percayalah, kawan, orang jujur selalu ada, bak jarum dalam tumpukan jerami sekalipun.\r\n\r\nKarya ke-16 J.S. Khairen.', 115000, 1000, 'bungkam-suara.jpg', 4, 7, '2026-05-13 06:27:31', '2026-05-13 06:27:31'),
(12, 'Melangkah', 'Listrik padam di seluruh Jawa dan Bali secara misterius! Ancaman nyata kekuatan baru yang hendak menaklukkan Nusantara.\r\n\r\nSaat yang sama, empat sahabat mendarat di Sumba, hanya untuk mendapati nasib ratusan juta manusia ada di tangan mereka! Empat mahasiswa jurusan Ekonomi ini, harus bertarung melawan pasukan berkuda yang bisa melontarkan listrik! Semua dipersulit oleh seorang buronan tingkat tinggi bertopeng pahlawan yang punya rencana mengerikan.\r\n\r\nTernyata pesan arwah nenek moyang itu benar-benar terwujud. \"Akan datang kegelapan yang berderap bersama ribuan kuda raksasa di kala malam. Mereka bangun setelah sekian lama, untuk menghancurkan Nusantara. Seorang lelaki dan seorang perempuan ditakdirkan membaurkan air di lautan dan api di pegunungan. Menyatukan tanah yang menghujam, dan udara yang terhampar.\"\r\n\r\nKisah tentang persahabatan, tentang jurang ego anak dan orang tua, tentang menyeimbangkan logika dan perasaan. Juga tentang melangkah menuju masa depan.\r\n\r\nBahwa, apa pun yang menjadi luka masa lalu, biarlah mengering bersama waktu.', 95000, 498, 'melangkah.jpg', 1, 7, '2026-05-13 06:30:01', '2026-05-13 23:32:09'),
(13, 'Bulan', 'Buku kedua dari series Bumi\r\nNama dia Seli, usianya 15 tahun. Dia sama seperti remaja yang lain. Miliki minat yang sama, dengar lagu-lagu yang sama, pergi ke gerai fast food, juga menonton drama bersiri, film, dan hal-hal yang disukai remaja.\r\n\r\nTetapi ada satu rahsia kecil Seli yang tidak pernah diketahui sesiapa pun. Sesuatu yang dia simpan sendiri sejak kecil. Sesuatu yang menakjubkan dengan tangannya.\r\n\r\nNama dia Seli. Dan tangannya boleh mengeluarkan petir.', 85000, 700, 'bulanseries.jpg', 3, 5, '2026-05-14 07:12:44', '2026-05-14 07:12:44'),
(14, 'Matahari', 'Buku ke-tiga dari series Bumi\r\n\r\nNamanya Ali, 15 tahun, kelas X. Jika saja orangtuanya mengizinkan, seharusnya dia sudah duduk di tingkat akhir ilmu fisika program doktor di universitas ternama. Ali tidak menyukai sekolahnya, guru-gurunya, teman-teman sekelasnya. Semua membosankan baginya. Tapi sejak dia mengetahui ada yang aneh pada diriku dan Seli, teman sekelasnya, hidupnya yang membosankan berubah seru. Aku bisa menghilang, dan Seli bisa mengeluarkan petir. Ali sendiri punya rahasia kecil. Dia bisa berubah menjadi beruang raksasa. Kami bertiga kemudian bertualang ke tempat-tempat menakjubkan. Namanya Ali. Dia tahu sejak dulu dunia ini tidak sesederhana yang dilihat orang. Dan di atas segalanya, dia akhirnya tahu persahabatan adalah hal yang paling utama.', 75000, 500, 'matahariseries.jpg', 3, 5, '2026-05-14 07:13:52', '2026-05-14 07:13:52');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-7zQhvWuEkDkaUXre', 's:7:\"forever\";', 2094059686),
('laravel-cache-9QvOZbxS9Sg6JD2Y', 's:7:\"forever\";', 2094124459),
('laravel-cache-aMF61eEAthWZrcA5', 's:7:\"forever\";', 2094127129),
('laravel-cache-as57bB4qeAeXLG1E', 's:7:\"forever\";', 2094050411),
('laravel-cache-b5NkVDePwf25sKR3', 's:7:\"forever\";', 2094126452),
('laravel-cache-cbDYYnHhsYTwqetc', 's:7:\"forever\";', 2094039749),
('laravel-cache-cl7ckrk2mZSEbfAF', 's:7:\"forever\";', 2093340626),
('laravel-cache-cXBTyvyShF8zmUWM', 's:7:\"forever\";', 2093340600),
('laravel-cache-ib0tRtmAtZdVpPgN', 's:7:\"forever\";', 2094059631),
('laravel-cache-j2HHkgcXI9T41BRk', 's:7:\"forever\";', 2093416442),
('laravel-cache-jcCWBGM6odhXxZ5k', 's:7:\"forever\";', 2094122979),
('laravel-cache-kvc22X9mABUV1Zf9', 's:7:\"forever\";', 2094100441),
('laravel-cache-lsyDw8Ia3oLbQ5dP', 's:7:\"forever\";', 2094128190),
('laravel-cache-MUsnVIt7aTHev0qX', 's:7:\"forever\";', 2093340213),
('laravel-cache-oGT7gPmicjBa7RJm', 's:7:\"forever\";', 2094023889),
('laravel-cache-Q5Gj9Clq5dkWT5Y8', 's:7:\"forever\";', 2094126763),
('laravel-cache-qk0rcL1d8Afksshf', 's:7:\"forever\";', 2094127242),
('laravel-cache-s3IYu5o8VtQi1rTV', 's:7:\"forever\";', 2094021983),
('laravel-cache-sw1kXokCFFLlQnsE', 's:7:\"forever\";', 2093342996),
('laravel-cache-tBApN70MEttYkq0f', 's:7:\"forever\";', 2093340737),
('laravel-cache-UEyQszOGXre8gIq9', 's:7:\"forever\";', 2094097074),
('laravel-cache-utEKOO2hBCoSIix8', 's:7:\"forever\";', 2094023759),
('laravel-cache-vp1f6LyNX2khm97n', 's:7:\"forever\";', 2094059988),
('laravel-cache-VWFmZHzxMdixNfRd', 's:7:\"forever\";', 2094026973),
('laravel-cache-W53WoE72ELnmMQdJ', 's:7:\"forever\";', 2094127264),
('laravel-cache-WVWNzQM32lmmjA5v', 's:7:\"forever\";', 2093336837),
('laravel-cache-X92fPD27snVFN1h2', 's:7:\"forever\";', 2094028048),
('laravel-cache-ybkL5rN2GHJpmWfR', 's:7:\"forever\";', 2094334617),
('laravel-cache-Yw4QKy1zRSV9zttA', 's:7:\"forever\";', 2094101064),
('laravel-cache-z7HpxaI1VfyVEtRe', 's:7:\"forever\";', 2093337047),
('laravel-cache-ZpNysM8cYHns9tVI', 's:7:\"forever\";', 2094039978);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `carts`
--

INSERT INTO `carts` (`id`, `user_id`, `created_at`, `updated_at`) VALUES
(5, 4, '2026-05-13 23:35:04', '2026-05-13 23:35:04'),
(7, 6, '2026-05-16 18:24:36', '2026-05-16 18:24:36');

-- --------------------------------------------------------

--
-- Table structure for table `cart_items`
--

CREATE TABLE `cart_items` (
  `id` bigint UNSIGNED NOT NULL,
  `cart_id` bigint UNSIGNED NOT NULL,
  `book_id` bigint UNSIGNED NOT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  `price` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cart_items`
--

INSERT INTO `cart_items` (`id`, `cart_id`, `book_id`, `quantity`, `price`, `created_at`, `updated_at`) VALUES
(7, 5, 5, 3, 168000.00, '2026-05-13 23:35:04', '2026-05-13 23:35:04'),
(10, 7, 1, 1, 112000.00, '2026-05-16 18:24:36', '2026-05-16 18:24:36');

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contacts`
--

INSERT INTO `contacts` (`id`, `name`, `email`, `phone`, `message`, `is_read`, `created_at`, `updated_at`) VALUES
(1, 'Test User', 'test@example.com', '081234567890', 'Ini adalah contoh pesan dari customer.', 0, '2026-05-13 12:05:54', '2026-05-13 12:05:54'),
(3, 'james', 'james@example.com', '01111111111111111111', 'test aja', 0, '2026-05-13 12:14:27', '2026-05-13 12:14:27'),
(4, 'ahn kono', 'kono@example.com', '0000000', 'testing non login', 1, '2026-05-14 05:50:43', '2026-05-14 06:56:43');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `genres`
--

CREATE TABLE `genres` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `genres`
--

INSERT INTO `genres` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Action', 'Genre yang menekankan pada adegan aksi, pertempuran, dan kecepatan.', '2026-04-29 00:59:20', '2026-04-29 00:59:20'),
(2, 'Romance', 'Genre yang menekankan pada hubungan romantis dan cinta.', '2026-04-29 00:59:20', '2026-04-29 00:59:20'),
(3, 'Fantasi', 'Genre yang mengeksplorasi imajinasi dan dunia yang tidak nyata', '2026-04-29 00:59:20', '2026-04-29 00:59:20'),
(4, 'Fiksi', 'Genre yang mengeksplorasi imajinasi dan dunia yang tidak nyata', '2026-04-29 00:59:20', '2026-04-29 00:59:20'),
(5, 'Mistery', 'Genre yang memecahkan suatu teka teki melalui petunjuk', '2026-04-29 00:59:20', '2026-04-29 00:59:20'),
(6, 'Komedi', 'Genre yang mengutamakan humor untuk menghibur penonton,', '2026-04-29 00:59:20', '2026-04-29 00:59:20'),
(9, 'Slice Of Life', 'genre ringan yang meneceritakan tentang keseharian', '2026-05-04 03:39:58', '2026-05-04 03:43:45'),
(18, 'Horror', 'Genre yang membuat pembaca merasa ketakutan', '2026-05-14 07:03:19', '2026-05-14 07:03:19'),
(19, 'Historical', 'Genre yang berlatar belakang berdasarkan sejarah', '2026-05-14 07:04:41', '2026-05-14 07:04:41'),
(20, 'Political', 'Genre yang berfokus pada fiksi politik', '2026-05-14 07:05:06', '2026-05-14 07:05:06');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_04_24_084742_create_genres_table', 1),
(5, '2026_04_24_084743_create_authors_table', 1),
(6, '2026_04_24_144611_create_books_table', 1),
(7, '2026_04_25_005322_create_personal_access_tokens_table', 1),
(8, '2026_04_28_015209_create_transactions_table', 1),
(9, '2026_05_13_185507_create_contacts_table', 2),
(10, '2026_05_14_043051_create_carts_table', 3),
(11, '2026_05_14_043154_create_cart_items_table', 3);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint UNSIGNED NOT NULL,
  `order_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `book_id` bigint UNSIGNED NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `order_number`, `customer_id`, `book_id`, `total_amount`, `created_at`, `updated_at`) VALUES
(1, 'ORD-0001', 2, 1, 100000.00, '2026-04-29 00:59:23', '2026-04-29 00:59:23'),
(2, 'ORD-0002', 2, 5, 180000.00, '2026-04-29 00:59:23', '2026-04-29 00:59:23'),
(3, 'ORD-6A04736EB9B63', 3, 1, 448000.00, '2026-05-13 05:49:50', '2026-05-13 05:49:50'),
(4, 'ORD-6A0475C320D19', 3, 2, 575000.00, '2026-05-13 05:59:47', '2026-05-13 05:59:47'),
(5, 'ORD-6A047E9FC93B6', 3, 10, 240000.00, '2026-05-13 06:37:35', '2026-05-13 06:37:35'),
(6, 'ORD-6A047EBBF03F6', 3, 5, 168000.00, '2026-05-13 06:38:03', '2026-05-13 06:38:03'),
(7, 'ORD-6A047F83C5FDE', 3, 12, 95000.00, '2026-05-13 06:41:23', '2026-05-13 06:41:23'),
(9, 'ORD-0007', 6, 9, 170000.00, '2026-05-13 23:18:46', '2026-05-13 23:18:46'),
(10, 'ORD-0008', 6, 12, 95000.00, '2026-05-13 23:32:09', '2026-05-13 23:32:09'),
(11, 'ORD-0009', 6, 10, 240000.00, '2026-05-13 23:33:09', '2026-05-13 23:33:09'),
(12, 'ORD-0010', 4, 10, 120000.00, '2026-05-13 23:34:36', '2026-05-13 23:34:36'),
(13, 'ORD-0011', 3, 1, 560000.00, '2026-05-14 06:44:15', '2026-05-14 06:44:15');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('customer','admin') COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'admin@example.com', NULL, '$2y$12$8165PKEC.IKx/w0JNtMTDe66tJis5y93e0XqiuR1pKOiJoaUeDs6a', 'admin', NULL, '2026-04-29 00:59:22', '2026-04-29 00:59:22'),
(2, 'Customer', 'customer@example.com', NULL, '$2y$12$zqdbPvbTpZs/wSrC2mwGsOVABUb/XjUv3sy3r07cUOjWwoqufkURS', 'customer', NULL, '2026-04-29 00:59:23', '2026-04-29 00:59:23'),
(3, 'james', 'james@example.com', NULL, '$2y$12$xRvH2Vprf/VMFuut3hx.ROSic0aciiTt6w8/6QJ5oigqSZG/aoE/i', 'customer', NULL, '2026-05-05 03:52:18', '2026-05-05 03:52:18'),
(4, 'hanie', 'han@example.com', NULL, '$2y$12$SAUXMUrOO6W/IgJxrqWL7ubfx6dcVRICIpFAvQDTE3ZSkYQKYcDsK', 'customer', NULL, '2026-05-05 04:29:24', '2026-05-05 04:29:24'),
(5, 'shua', 'shua@example.com', NULL, '$2y$12$kOxtBhhmHuuhd26Mc.L0JuMKcqSVh6OgbWP/08AWtqK0EiTdq47iG', 'customer', NULL, '2026-05-05 04:32:11', '2026-05-05 04:32:11'),
(6, 'keonho', 'kono@example.com', NULL, '$2y$12$ni6kPVDwTtT2zTpA0vTVAu1bqrrh9fCC.VmIua9hS.bGFWxLmFksO', 'customer', NULL, '2026-05-05 05:09:10', '2026-05-05 05:09:10');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `authors`
--
ALTER TABLE `authors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`id`),
  ADD KEY `books_genre_id_foreign` (`genre_id`),
  ADD KEY `books_author_id_foreign` (`author_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `carts_user_id_foreign` (`user_id`);

--
-- Indexes for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cart_items_cart_id_foreign` (`cart_id`),
  ADD KEY `cart_items_book_id_foreign` (`book_id`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `genres`
--
ALTER TABLE `genres`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transactions_customer_id_foreign` (`customer_id`),
  ADD KEY `transactions_book_id_foreign` (`book_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `authors`
--
ALTER TABLE `authors`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `books`
--
ALTER TABLE `books`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `genres`
--
ALTER TABLE `genres`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `books`
--
ALTER TABLE `books`
  ADD CONSTRAINT `books_author_id_foreign` FOREIGN KEY (`author_id`) REFERENCES `authors` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `books_genre_id_foreign` FOREIGN KEY (`genre_id`) REFERENCES `genres` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `carts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD CONSTRAINT `cart_items_book_id_foreign` FOREIGN KEY (`book_id`) REFERENCES `books` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_items_cart_id_foreign` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_book_id_foreign` FOREIGN KEY (`book_id`) REFERENCES `books` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transactions_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
