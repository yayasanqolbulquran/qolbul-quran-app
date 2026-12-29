# Website Yayasan Qolbul Qur’an

Website awal Yayasan Qolbul Qur’an Desa Rantau Badak Lamo. Dibangun dengan React + Vite, Supabase, GitHub, dan Netlify.

## Fitur versi awal
- Website publik responsif berbahasa Indonesia.
- Beranda, profil, program, berita, galeri, dan kontak.
- Login admin menggunakan Supabase Auth.
- Admin dapat menambah dan menghapus program serta berita.
- Data program, berita, dan galeri dibaca dari Supabase setelah konfigurasi selesai.
- Row Level Security (RLS) membatasi perubahan data kepada user yang tercatat sebagai admin.

## 1. Persiapan Supabase
1. Buat proyek di https://supabase.com dan simpan Project URL serta anon/publishable key.
2. Buka **SQL Editor** pada dashboard Supabase.
3. Salin dan jalankan isi file `supabase/schema.sql`.
4. Buka **Authentication > Users**, lalu buat user admin dengan email dan kata sandi yang kuat.
5. Salin UUID user admin tersebut.
6. Kembali ke SQL Editor, jalankan perintah berikut dengan UUID yang benar:

```sql
insert into public.user_roles (user_id)
values ('GANTI_DENGAN_UUID_USER_ADMIN');
```

Jangan membagikan service_role key. Aplikasi browser hanya memakai anon/publishable key. Jangan menambahkan user lain ke `user_roles` kecuali memang diberi wewenang sebagai admin.

## 2. Menyiapkan aplikasi di komputer
Pastikan Node.js versi LTS sudah terpasang. Dari folder proyek, jalankan:

```bash
npm install
```

Salin `.env.example` menjadi `.env`, kemudian isi:

```env
VITE_SUPABASE_URL=https://PROJECT_ID.supabase.co
VITE_SUPABASE_ANON_KEY=ANON_ATAU_PUBLISHABLE_KEY_ANDA
```

Jalankan aplikasi:

```bash
npm run dev
```

Untuk menguji hasil build:

```bash
npm run build
npm run preview
```

## 3. Upload ke GitHub
1. Buat repository baru di https://github.com.
2. Ekstrak folder proyek ini.
3. Upload seluruh isi folder ke repository (termasuk `supabase/schema.sql`).
4. Jangan upload file `.env` atau secret key. File tersebut sudah dikecualikan melalui `.gitignore`.

## 4. Deploy ke Netlify
1. Masuk ke https://netlify.com.
2. Pilih **Add new site > Import an existing project**.
3. Hubungkan GitHub dan pilih repository proyek.
4. Build command: `npm run build`.
5. Publish directory: `dist`.
6. Pada **Site configuration > Environment variables**, tambahkan:
   - `VITE_SUPABASE_URL`
   - `VITE_SUPABASE_ANON_KEY`
7. Deploy site. Setiap push ke branch yang terhubung akan memicu deploy baru.

File `netlify.toml` telah mengatur build dan fallback untuk aplikasi React.

## 5. Menambahkan foto galeri
Versi awal menampilkan data galeri dari tabel `gallery`. Untuk menambahkan foto:
1. Di Supabase buka **Storage**, buat bucket bernama `galeri` dan aktifkan akses publik untuk membaca foto.
2. Upload foto kegiatan.
3. Salin public URL foto.
4. Tambahkan baris pada tabel `gallery` melalui Table Editor, isi `caption` dan `image_url`.

Kebijakan RLS tabel `gallery` pada schema membatasi perubahan baris kepada admin. Pengaturan kebijakan upload Storage perlu ditambahkan sebelum upload dilakukan dari aplikasi admin. Untuk versi awal, unggah foto melalui dashboard Supabase.

## Catatan penting sebelum dipublikasikan
- Isi sejarah resmi, visi-misi yang disahkan, nama pengurus, legalitas, alamat rinci, nomor WhatsApp, email, serta tautan media sosial berdasarkan data resmi yayasan.
- Program dan berita awal di schema adalah contoh awal, bukan klaim bahwa kegiatan tersebut sudah berjalan.
- Halaman donasi/transaksi pembayaran belum diaktifkan. Jangan mengumumkan rekening atau menerima pembayaran sebelum informasi penerima dan prosedur verifikasi disahkan yayasan.
- Panel admin saat ini mengelola program dan berita. Pengelolaan galeri dari panel, formulir donasi, laporan keuangan, dan manajemen pengurus dapat ditambahkan pada tahap berikutnya.
- Sebelum go-live, uji login admin, hak akses RLS, tampilan ponsel, dan data yang dipublikasikan.

## Pengembangan berikutnya
1. Formulir donasi dengan verifikasi manual dan bukti transaksi.
2. Pengelolaan galeri langsung dari panel admin.
3. Manajemen pengurus dan halaman legalitas.
4. Dashboard rekap donasi dan laporan kegiatan.
5. Kontak WhatsApp serta tautan media sosial resmi.
