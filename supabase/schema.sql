-- Jalankan seluruh SQL ini di Supabase Dashboard > SQL Editor.
-- 1. Tabel profil peran: hanya user yang terdaftar di sini berhak mengelola konten.
create table if not exists public.user_roles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  role text not null default 'admin' check (role in ('admin')),
  created_at timestamptz not null default now()
);

create or replace function public.is_yayasan_admin()
returns boolean language sql stable security definer set search_path = public
as $$ select exists(select 1 from public.user_roles where user_id = auth.uid() and role = 'admin'); $$;

create table if not exists public.programs (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  category text default 'Program',
  description text not null,
  created_at timestamptz not null default now()
);
create table if not exists public.news (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  category text default 'Informasi',
  content text not null,
  created_at timestamptz not null default now()
);
create table if not exists public.gallery (
  id uuid primary key default gen_random_uuid(),
  caption text,
  image_url text not null,
  created_at timestamptz not null default now()
);

alter table public.user_roles enable row level security;
alter table public.programs enable row level security;
alter table public.news enable row level security;
alter table public.gallery enable row level security;

-- Hak baca publik.
drop policy if exists "Public can read programs" on public.programs;
create policy "Public can read programs" on public.programs for select using (true);
drop policy if exists "Public can read news" on public.news;
create policy "Public can read news" on public.news for select using (true);
drop policy if exists "Public can read gallery" on public.gallery;
create policy "Public can read gallery" on public.gallery for select using (true);

-- Hanya akun yang dimasukkan ke user_roles yang boleh mengubah konten.
drop policy if exists "Admins manage programs" on public.programs;
create policy "Admins manage programs" on public.programs for all using (public.is_yayasan_admin()) with check (public.is_yayasan_admin());
drop policy if exists "Admins manage news" on public.news;
create policy "Admins manage news" on public.news for all using (public.is_yayasan_admin()) with check (public.is_yayasan_admin());
drop policy if exists "Admins manage gallery" on public.gallery;
create policy "Admins manage gallery" on public.gallery for all using (public.is_yayasan_admin()) with check (public.is_yayasan_admin());
drop policy if exists "Admins can read roles" on public.user_roles;
create policy "Admins can read roles" on public.user_roles for select using (public.is_yayasan_admin());

-- Data awal contoh. Silakan ubah/hapus melalui dashboard atau panel admin.
insert into public.programs (title,category,description) values
('Pendidikan Al-Qur’an','Pendidikan','Mendukung pembelajaran membaca, memahami, dan mencintai Al-Qur’an sejak dini.'),
('Pembinaan Keislaman','Keagamaan','Mendorong kegiatan keagamaan dan pembinaan akhlak di lingkungan masyarakat.'),
('Kegiatan Sosial','Sosial','Menumbuhkan kepedulian dan semangat berbagi melalui kegiatan sosial kemasyarakatan.')
on conflict do nothing;
insert into public.news (title,category,content) values
('Selamat datang di website Yayasan Qolbul Qur’an','Pengumuman','Website ini menjadi ruang informasi dan komunikasi kegiatan yayasan.')
on conflict do nothing;

-- Setelah membuat akun admin di Authentication > Users, ganti UUID di bawah ini
-- lalu jalankan: insert into public.user_roles (user_id) values ('UUID-USER-ADMIN');

-- Opsional: buat bucket Storage bernama "galeri" dan set public access untuk membaca.
-- Upload foto galeri dan masukkan URL publiknya ke tabel public.gallery.
