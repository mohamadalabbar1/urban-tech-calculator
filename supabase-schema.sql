-- URBAN TECH AND REPAIR Price Calculator — Supabase schema + seed data
-- Run this whole file once in Supabase: SQL Editor > New query > paste > Run.
-- It is safe to run again: it drops and recreates the three tables.

drop table if exists public.price_options cascade;
drop table if exists public.discounts cascade;
drop table if exists public.settings cascade;

create table public.price_options (
  id text primary key,
  tab text not null,
  section text not null,
  label text not null,
  price numeric not null default 0,
  sort_order integer not null default 0
);
create table public.discounts (
  id text primary key,
  label text not null,
  kind text not null check (kind in ('fixed','percent')),
  value numeric not null default 0,
  sort_order integer not null default 0
);
create table public.settings (
  key text primary key,
  value text not null
);

-- Realtime: needed so price changes appear on open pages without a reload.
alter publication supabase_realtime add table public.price_options;
alter publication supabase_realtime add table public.discounts;

-- Access: this is an internal store tool. The anon key is public by design,
-- and the admin password (32246, your zip code) is NOT real security —
-- anyone with the link who knows it can open Admin. Do not put
-- customer or payment data in these tables.
alter table public.price_options enable row level security;
alter table public.discounts enable row level security;
alter table public.settings enable row level security;
create policy "public read" on public.price_options for select using (true);
create policy "public write" on public.price_options for all using (true) with check (true);
create policy "public read" on public.discounts for select using (true);
create policy "public write" on public.discounts for all using (true) with check (true);
create policy "public read" on public.settings for select using (true);
create policy "public write" on public.settings for all using (true) with check (true);

-- Seed: 131 price options
insert into public.price_options (id, tab, section, label, price, sort_order) values
  ('laptop_screen_Under_14', 'laptop', 'screen', 'Under 14"', 20, 0),
  ('laptop_screen_14_14_9', 'laptop', 'screen', '14"-14.9"', 30, 1),
  ('laptop_screen_15_15_9', 'laptop', 'screen', '15"-15.9"', 50, 2),
  ('laptop_screen_16_And_Up', 'laptop', 'screen', '16" And Up', 70, 3),
  ('laptop_processor_C2D_Pentium', 'laptop', 'processor', 'C2D/Pentium', -20, 4),
  ('laptop_processor_Celeron', 'laptop', 'processor', 'Celeron', -20, 5),
  ('laptop_processor_i3_Ryzen_3', 'laptop', 'processor', 'i3/Ryzen 3', 10, 6),
  ('laptop_processor_i5_Ryzen_5', 'laptop', 'processor', 'i5/Ryzen 5', 40, 7),
  ('laptop_processor_i7_Ryzen_7', 'laptop', 'processor', 'i7/Ryzen 7', 70, 8),
  ('laptop_processor_i9_Ryzen_9', 'laptop', 'processor', 'i9/Ryzen 9', 120, 9),
  ('laptop_gen_5th', 'laptop', 'gen', '5th', 0, 10),
  ('laptop_gen_6th', 'laptop', 'gen', '6th', 5, 11),
  ('laptop_gen_7th', 'laptop', 'gen', '7th', 10, 12),
  ('laptop_gen_8th', 'laptop', 'gen', '8th', 30, 13),
  ('laptop_gen_9th', 'laptop', 'gen', '9th', 40, 14),
  ('laptop_gen_10th', 'laptop', 'gen', '10th', 80, 15),
  ('laptop_gen_11th', 'laptop', 'gen', '11th', 150, 16),
  ('laptop_gen_12th', 'laptop', 'gen', '12th', 210, 17),
  ('laptop_gen_13th', 'laptop', 'gen', '13th', 300, 18),
  ('laptop_gen_14th', 'laptop', 'gen', '14th', 400, 19),
  ('laptop_ram_ddr4_2GB', 'laptop', 'ram_ddr4', '2GB', 0, 20),
  ('laptop_ram_ddr4_4GB', 'laptop', 'ram_ddr4', '4GB', 5, 21),
  ('laptop_ram_ddr4_8GB', 'laptop', 'ram_ddr4', '8GB', 15, 22),
  ('laptop_ram_ddr4_12GB', 'laptop', 'ram_ddr4', '12GB', 30, 23),
  ('laptop_ram_ddr4_16GB', 'laptop', 'ram_ddr4', '16GB', 50, 24),
  ('laptop_ram_ddr4_24GB', 'laptop', 'ram_ddr4', '24GB', 75, 25),
  ('laptop_ram_ddr4_32GB', 'laptop', 'ram_ddr4', '32GB', 100, 26),
  ('laptop_ram_ddr4_64GB', 'laptop', 'ram_ddr4', '64GB', 150, 27),
  ('laptop_ram_ddr5_2GB', 'laptop', 'ram_ddr5', '2GB', 20, 28),
  ('laptop_ram_ddr5_4GB', 'laptop', 'ram_ddr5', '4GB', 35, 29),
  ('laptop_ram_ddr5_8GB', 'laptop', 'ram_ddr5', '8GB', 80, 30),
  ('laptop_ram_ddr5_12GB', 'laptop', 'ram_ddr5', '12GB', 115, 31),
  ('laptop_ram_ddr5_16GB', 'laptop', 'ram_ddr5', '16GB', 150, 32),
  ('laptop_ram_ddr5_24GB', 'laptop', 'ram_ddr5', '24GB', 300, 33),
  ('laptop_ram_ddr5_32GB', 'laptop', 'ram_ddr5', '32GB', 450, 34),
  ('laptop_ram_ddr5_64GB', 'laptop', 'ram_ddr5', '64GB', 800, 35),
  ('laptop_ssd_128GB', 'laptop', 'ssd', '128GB', 20, 36),
  ('laptop_ssd_256GB', 'laptop', 'ssd', '256GB', 40, 37),
  ('laptop_ssd_512GB', 'laptop', 'ssd', '512GB', 60, 38),
  ('laptop_ssd_1TB', 'laptop', 'ssd', '1TB', 150, 39),
  ('laptop_ssd_2TB', 'laptop', 'ssd', '2TB', 270, 40),
  ('laptop_ssd_4TB', 'laptop', 'ssd', '4TB', 400, 41),
  ('laptop_hdd_128GB', 'laptop', 'hdd', '128GB', 5, 42),
  ('laptop_hdd_256GB', 'laptop', 'hdd', '256GB', 10, 43),
  ('laptop_hdd_512GB', 'laptop', 'hdd', '512GB', 15, 44),
  ('laptop_hdd_1TB', 'laptop', 'hdd', '1TB', 30, 45),
  ('laptop_hdd_2TB', 'laptop', 'hdd', '2TB', 45, 46),
  ('laptop_hdd_4TB', 'laptop', 'hdd', '4TB', 70, 47),
  ('laptop_extras_Dedicated_Graphics', 'laptop', 'extras', 'Dedicated Graphics', 30, 48),
  ('laptop_extras_2_in_1', 'laptop', 'extras', '2-in-1', 30, 49),
  ('laptop_extras_Toughbook', 'laptop', 'extras', 'Toughbook', 30, 50),
  ('laptop_extras_4K_screen', 'laptop', 'extras', '4K screen', 40, 51),
  ('laptop_extras_Touchscreen', 'laptop', 'extras', 'Touchscreen', 40, 52),
  ('laptop_extras_Gaming_GPU', 'laptop', 'extras', 'Gaming GPU', 100, 53),
  ('desktop_type_Mid_Tower', 'desktop', 'type', 'Mid-Tower', 5, 54),
  ('desktop_type_SFF', 'desktop', 'type', 'SFF', 10, 55),
  ('desktop_type_USFF', 'desktop', 'type', 'USFF', 15, 56),
  ('desktop_type_AIO_20', 'desktop', 'type', 'AIO 20"', 30, 57),
  ('desktop_type_AIO_24', 'desktop', 'type', 'AIO 24"', 50, 58),
  ('desktop_type_AIO_27', 'desktop', 'type', 'AIO 27"', 70, 59),
  ('desktop_processor_C2D_Pentium_A4', 'desktop', 'processor', 'C2D/Pentium/A4', -10, 60),
  ('desktop_processor_i3_A6_A8', 'desktop', 'processor', 'i3/A6/A8', 5, 61),
  ('desktop_processor_i5_A10', 'desktop', 'processor', 'i5/A10', 40, 62),
  ('desktop_processor_i7', 'desktop', 'processor', 'i7', 80, 63),
  ('desktop_processor_i9', 'desktop', 'processor', 'i9', 150, 64),
  ('desktop_gen_6th', 'desktop', 'gen', '6th', 0, 65),
  ('desktop_gen_7th', 'desktop', 'gen', '7th', 5, 66),
  ('desktop_gen_8th', 'desktop', 'gen', '8th', 15, 67),
  ('desktop_gen_9th', 'desktop', 'gen', '9th', 25, 68),
  ('desktop_gen_10th', 'desktop', 'gen', '10th', 40, 69),
  ('desktop_gen_11th', 'desktop', 'gen', '11th', 70, 70),
  ('desktop_gen_12th', 'desktop', 'gen', '12th', 170, 71),
  ('desktop_gen_13th', 'desktop', 'gen', '13th', 280, 72),
  ('desktop_gen_14th', 'desktop', 'gen', '14th', 350, 73),
  ('desktop_ram_ddr4_2GB', 'desktop', 'ram_ddr4', '2GB', -15, 74),
  ('desktop_ram_ddr4_4GB', 'desktop', 'ram_ddr4', '4GB', 10, 75),
  ('desktop_ram_ddr4_8GB', 'desktop', 'ram_ddr4', '8GB', 30, 76),
  ('desktop_ram_ddr4_12GB', 'desktop', 'ram_ddr4', '12GB', 40, 77),
  ('desktop_ram_ddr4_16GB', 'desktop', 'ram_ddr4', '16GB', 55, 78),
  ('desktop_ram_ddr4_24GB', 'desktop', 'ram_ddr4', '24GB', 70, 79),
  ('desktop_ram_ddr4_32GB', 'desktop', 'ram_ddr4', '32GB', 90, 80),
  ('desktop_ram_ddr4_64GB', 'desktop', 'ram_ddr4', '64GB', 150, 81),
  ('desktop_ram_ddr4_128GB', 'desktop', 'ram_ddr4', '128GB', 250, 82),
  ('desktop_ram_ddr5_2GB', 'desktop', 'ram_ddr5', '2GB', 25, 83),
  ('desktop_ram_ddr5_4GB', 'desktop', 'ram_ddr5', '4GB', 50, 84),
  ('desktop_ram_ddr5_8GB', 'desktop', 'ram_ddr5', '8GB', 90, 85),
  ('desktop_ram_ddr5_12GB', 'desktop', 'ram_ddr5', '12GB', 125, 86),
  ('desktop_ram_ddr5_16GB', 'desktop', 'ram_ddr5', '16GB', 160, 87),
  ('desktop_ram_ddr5_24GB', 'desktop', 'ram_ddr5', '24GB', 230, 88),
  ('desktop_ram_ddr5_32GB', 'desktop', 'ram_ddr5', '32GB', 300, 89),
  ('desktop_ram_ddr5_64GB', 'desktop', 'ram_ddr5', '64GB', 700, 90),
  ('desktop_ram_ddr5_128GB', 'desktop', 'ram_ddr5', '128GB', 1300, 91),
  ('desktop_ssd_128GB', 'desktop', 'ssd', '128GB', 15, 92),
  ('desktop_ssd_256GB', 'desktop', 'ssd', '256GB', 35, 93),
  ('desktop_ssd_512GB', 'desktop', 'ssd', '512GB', 55, 94),
  ('desktop_ssd_1TB', 'desktop', 'ssd', '1TB', 90, 95),
  ('desktop_ssd_2TB', 'desktop', 'ssd', '2TB', 150, 96),
  ('desktop_hdd_128GB', 'desktop', 'hdd', '128GB', 5, 97),
  ('desktop_hdd_256GB', 'desktop', 'hdd', '256GB', 10, 98),
  ('desktop_hdd_500GB', 'desktop', 'hdd', '500GB', 15, 99),
  ('desktop_hdd_1TB', 'desktop', 'hdd', '1TB', 30, 100),
  ('desktop_hdd_4TB', 'desktop', 'hdd', '4TB', 60, 101),
  ('desktop_extras_On_Board_Wifi', 'desktop', 'extras', 'On-Board Wifi', 20, 102),
  ('desktop_extras_Dedicated_Graphics', 'desktop', 'extras', 'Dedicated Graphics', 30, 103),
  ('desktop_extras_Touchscreen', 'desktop', 'extras', 'Touchscreen', 30, 104),
  ('monitor_size_20', 'monitor', 'size', '20"', 30, 105),
  ('monitor_size_21', 'monitor', 'size', '21"', 35, 106),
  ('monitor_size_22', 'monitor', 'size', '22"', 40, 107),
  ('monitor_size_23', 'monitor', 'size', '23"', 45, 108),
  ('monitor_size_24', 'monitor', 'size', '24"', 50, 109),
  ('monitor_size_25', 'monitor', 'size', '25"', 55, 110),
  ('monitor_size_27', 'monitor', 'size', '27"', 70, 111),
  ('monitor_size_28', 'monitor', 'size', '28"', 90, 112),
  ('monitor_size_30', 'monitor', 'size', '30"', 120, 113),
  ('monitor_size_32', 'monitor', 'size', '32"', 140, 114),
  ('monitor_size_34', 'monitor', 'size', '34"', 180, 115),
  ('monitor_size_35', 'monitor', 'size', '35"', 200, 116),
  ('monitor_size_36', 'monitor', 'size', '36"', 240, 117),
  ('monitor_year_2022_or_older', 'monitor', 'year', '2022 or older', 0, 118),
  ('monitor_year_2023', 'monitor', 'year', '2023', 20, 119),
  ('monitor_year_2024', 'monitor', 'year', '2024', 40, 120),
  ('monitor_year_2025', 'monitor', 'year', '2025', 60, 121),
  ('monitor_year_2026', 'monitor', 'year', '2026', 80, 122),
  ('monitor_year_2027', 'monitor', 'year', '2027', 100, 123),
  ('monitor_extras_USB_C', 'monitor', 'extras', 'USB C', 5, 124),
  ('monitor_extras_Curved', 'monitor', 'extras', 'Curved', 40, 125),
  ('monitor_extras_4k_Resolution', 'monitor', 'extras', '4k Resolution', 70, 126),
  ('monitor_extras_Borderless', 'monitor', 'extras', 'Borderless', 20, 127),
  ('monitor_extras_Speakers', 'monitor', 'extras', 'Speakers', 10, 128),
  ('monitor_extras_Webcam', 'monitor', 'extras', 'Webcam', 20, 129),
  ('monitor_extras_Touchscreen', 'monitor', 'extras', 'Touchscreen', 60, 130);

-- Seed: 8 discounts
insert into public.discounts (id, label, kind, value, sort_order) values
  ('no_webcam', 'No Webcam', 'fixed', -10, 0),
  ('mgr10', 'Manager Discount', 'percent', 10, 1),
  ('mgr15', 'Manager Discount', 'percent', 15, 2),
  ('mixed4', 'Mixed Lot of 4', 'percent', 20, 3),
  ('partner25', 'Partner Discount', 'percent', 25, 4),
  ('gradec', 'Grade C', 'percent', 30, 5),
  ('bulk40', 'Wholesale Bulk', 'percent', 40, 6),
  ('emp70', 'Employee Discount', 'percent', 70, 7);

insert into public.settings (key, value) values ('admin_password', '32246'), ('tax_rate', '0.075');

-- Check: run these after: select count(*) from public.price_options; -- expect 131
-- select count(*) from public.discounts; -- expect 8
