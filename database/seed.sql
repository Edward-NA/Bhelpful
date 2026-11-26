-- Data demo B-Helpful. Import SETELAH database/schema.sql.
-- Akun demo (password di-hash bcrypt): admin/admin123, user/user123, organizer1..3/12345678
USE `webpage`;

INSERT INTO `users` (`id`, `username`, `password`, `role`, `email`) VALUES
(1, 'admin', '$2y$10$T9fdIhRtMAMmTI0V6v3kbORtmhuZ0.HxOut9z8bjx/TOUN4WPaYtu', 'admin', 'admin@example.com'),
(3, 'user', '$2y$10$XmOFZoTG1xvZDWs7fhdBgOHwky2d0oO.NogKVopPzR766rN3G.EbS', 'user', 'user@example.com'),
(4, 'organizer1', '$2y$10$EzY4Ro.lvYt1xAn4MtEt/uHtLZbqBFjH72yDPOonIQUA01WoXvOgG', 'organizer', 'organizer1@example.com'),
(5, 'organizer2', '$2y$10$cT1kDW0XZlPkrJYsZz6vEeaVyyXDGS2LdaW8sihHl/Lw3ev2TvWDO', 'organizer', 'organizer2@example.com'),
(6, 'organizer3', '$2y$10$NXmobn/YH.grfyTvr.LuMO38Fvj73Ag49dus0UYLzPxw5TsaMWmH6', 'organizer', 'organizer3@example.com');

INSERT INTO `events` (`id`, `title`, `description`, `image_path`, `location`, `event_date`, `max_quota`, `available_slots`, `hours_reward`, `created_by`, `created_at`) VALUES
(1, 'TreeLife', 'Planting Tree around Binus Semarang', 'assets/trash_hero_logo.png', 'Binus Alam Semarang', '2026-05-20 08:00:00', 20, 20, 2, 4, '2026-05-13 03:37:03'),
(2, 'PlantLife', 'Planting Plants At Binus Alam Sutra', 'assets/trash_hero_logo.png', 'Binus Alam Sutra Beach', '2026-05-20 08:00:00', 10, 20, 2, 4, '2026-05-13 03:43:53'),
(3, 'TeachFuture', 'Teaching Kids For The Future', 'assets/trash_hero_logo.png', 'Binus Kemanggisan', '2026-12-20 12:00:00', 5, 5, 5, 5, '2026-05-13 03:46:30'),
(4, 'CleanWave', 'Cleaning beach areas to reduce pollution', 'assets/trash_hero_logo.png', 'Ancol Beach Jakarta', '2026-06-01 07:00:00', 30, 30, 3, 4, '2026-05-13 04:00:00'),
(5, 'FoodForAll', 'Distributing food packages to homeless people', 'assets/trash_hero_logo.png', 'Bandung City Center', '2026-06-03 09:00:00', 25, 25, 4, 5, '2026-05-13 04:05:00'),
(6, 'CodeFuture', 'Teaching basic programming for high school students', 'assets/trash_hero_logo.png', 'Binus Alam Sutra', '2026-06-05 10:00:00', 15, 15, 5, 6, '2026-05-13 04:10:00'),
(7, 'GreenEarth', 'Community tree planting activity', 'assets/trash_hero_logo.png', 'Bogor Botanical Garden', '2026-06-08 08:30:00', 40, 40, 3, 4, '2026-05-13 04:15:00'),
(8, 'BrightKids', 'Helping children learn mathematics and English', 'assets/trash_hero_logo.png', 'Binus Kemanggisan', '2026-06-10 13:00:00', 20, 20, 5, 5, '2026-05-13 04:20:00'),
(9, 'RiverCare', 'Cleaning rivers and educating citizens about waste', 'assets/trash_hero_logo.png', 'Ciliwung River Jakarta', '2026-06-12 07:30:00', 35, 35, 4, 6, '2026-05-13 04:25:00'),
(10, 'HealthFirst', 'Free health checkup for local communities', 'assets/trash_hero_logo.png', 'Bekasi Community Hall', '2026-06-15 09:00:00', 50, 50, 6, 4, '2026-05-13 04:30:00'),
(11, 'BookShare', 'Collecting and donating books to rural schools', 'assets/trash_hero_logo.png', 'Depok Library Center', '2026-06-18 10:00:00', 18, 18, 3, 5, '2026-05-13 04:35:00'),
(12, 'OceanCare', 'Protecting marine ecosystems and beach cleanup', 'assets/trash_hero_logo.png', 'Bali Beach Area', '2026-06-20 06:00:00', 45, 45, 5, 6, '2026-05-13 04:40:00'),
(13, 'EduSupport', 'Providing free tutoring sessions for students', 'assets/trash_hero_logo.png', 'Tangerang Selatan', '2026-06-22 14:00:00', 22, 22, 4, 4, '2026-05-13 04:45:00'),
(14, 'HopeVillage', 'Helping renovate homes in rural villages', 'assets/trash_hero_logo.png', 'Garut West Java', '2026-06-25 08:00:00', 12, 12, 8, 5, '2026-05-13 04:50:00'),
(15, 'BloodDonate', 'Blood donation campaign for hospitals', 'assets/trash_hero_logo.png', 'Binus Syahdan', '2026-06-27 09:30:00', 60, 60, 2, 6, '2026-05-13 04:55:00'),
(16, 'TrashHero', 'City park cleanup and recycling campaign', 'assets/trash_hero_logo.png', 'Bandung City Park', '2026-07-01 07:00:00', 28, 28, 3, 4, '2026-05-13 05:00:00'),
(17, 'SmileKids', 'Organizing games and learning for orphanages', 'assets/trash_hero_logo.png', 'Jakarta Orphanage Center', '2026-07-03 11:00:00', 16, 16, 5, 5, '2026-05-13 05:05:00'),
(18, 'FutureLeaders', 'Leadership seminar for teenagers', 'assets/trash_hero_logo.png', 'Binus Anggrek', '2026-07-05 13:00:00', 70, 70, 2, 6, '2026-05-13 05:10:00'),
(19, 'WaterSave', 'Campaign about water conservation and sustainability', 'assets/trash_hero_logo.png', 'Semarang City Hall', '2026-07-08 08:00:00', 33, 33, 4, 4, '2026-05-13 05:15:00'),
(20, 'CareElderly', 'Helping elderly communities with daily activities', 'assets/trash_hero_logo.png', 'Surabaya Senior Center', '2026-07-10 09:00:00', 14, 14, 6, 5, '2026-05-13 05:20:00'),
(21, 'PlantHope', 'Urban farming and planting vegetables together', 'assets/trash_hero_logo.png', 'Jakarta Urban Farm', '2026-07-12 07:30:00', 26, 26, 3, 6, '2026-05-13 05:25:00'),
(22, 'CharityRun', '5K charity run for education fundraising', 'assets/trash_hero_logo.png', 'Gelora Bung Karno', '2026-07-15 06:00:00', 100, 100, 4, 4, '2026-05-13 05:30:00'),
(23, 'DigitalHelp', 'Teaching elderly people how to use smartphones', 'assets/trash_hero_logo.png', 'Bandung Community Center', '2026-07-18 10:00:00', 20, 20, 5, 5, '2026-05-13 05:35:00'),
(24, 'cat feeding', 'fee cats', 'assets/trash_hero_logo.png', 'jakarta', '2026-05-16 15:09:00', 1, 1, 5, 4, '2026-05-13 08:09:25'),
(25, 'dog feeding', 'kasih makan anjing', 'assets/uploads/1778660716_dogfeeding.webp', 'jakarta barat', '2026-05-29 15:24:00', 2, 2, 5, 4, '2026-05-13 08:25:16');

INSERT INTO `registrations` (`id`, `user_id`, `event_id`, `status`, `attendance`, `registered_at`) VALUES
(2, 3, 1, 'accepted', 'absent', '2026-05-13 08:04:17'),
(3, 3, 25, 'pending', 'absent', '2026-05-13 08:30:57');
