# Website Masjid Muhammadiyah At-Taqwa

Website statis untuk Vercel, dengan login admin (email dan password) lewat Supabase.

## 1. Siapkan Supabase (sekali saja)
1. Buat proyek di supabase.com.
2. Buka SQL Editor, tempel isi `supabase/schema.sql`, lalu Run.
3. Authentication > Sign In / Providers > Email: matikan "Allow new users to sign up" (agar orang luar tidak bisa mendaftar).
4. Authentication > Users > Add user > Create new user. Isi email dan password admin, centang Auto Confirm User.
5. Kembali ke SQL Editor, jalankan (ganti emailnya):
   `insert into public.admins (user_id) select id from auth.users where email = 'admin@contoh.com';`
   Ulangi langkah 4 dan 5 untuk setiap pengurus yang jadi admin.
6. Project Settings > API: salin Project URL dan kunci anon/publishable ke `config.js`.

## 2. Deploy ke Vercel
1. Unggah semua isi folder ini ke repository GitHub.
2. Di vercel.com: Add New > Project > import repository, Framework Preset: Other, Deploy.

## 3. Memakai dashboard admin
Buka `alamat-website/#admin` (atau tautan "Login admin" di footer), masuk dengan email dan password.
Admin bisa mengganti foto latar beranda, judul, tagline, nomor WhatsApp, dan data rekening.

## Mengubah isi lain
- Foto program: timpa file di folder `img/` (tahsin.jpg, amma.jpg, it.jpg, beladiri.jpg).
- Teks program dan lainnya: edit `index.html`.
- Jadi aplikasi Android: pwabuilder.com, masukkan alamat Vercel.
