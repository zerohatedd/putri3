# Panduan Admin 3Putri Travel

## Setup pertama kali

1. Buat project di Supabase, lalu salin **Project URL** dan **anon public key** ke `.env.local` berdasarkan `.env.example`.
2. Buka **SQL Editor** Supabase dan jalankan isi `supabase/schema.sql`.
3. Di menu **Storage**, buat bucket bernama `trip-images` dan aktifkan opsi **Public bucket**.
4. Di menu **Authentication > Users**, buat satu pengguna admin memakai email dan password. Untuk reset password, pastikan URL aplikasi Anda ada di Authentication > URL Configuration.
5. Jalankan `npm install` lalu `npm run dev`.

## Menambah trip

1. Buka `/admin/login` dan masuk menggunakan akun admin.
2. Pilih **Tambah Trip**. Isi nama, deskripsi, harga, itinerary (satu baris per agenda), dan fasilitas (pisahkan dengan koma).
3. Pilih foto; sistem mengecilkan ukuran foto di browser sebelum mengunggahnya agar lebih ramah koneksi seluler.
4. Klik **Tambah Trip**. URL otomatis memakai slug dari nama trip dan trip langsung tampil di halaman publik.

## Mengubah atau menghapus trip

Di dashboard pilih **Edit** untuk memperbarui data, atau **Hapus** lalu konfirmasi dialog. Untuk mengganti foto, unggah foto baru saat edit.

> Catatan: foto dan testimoni demo menggunakan placeholder. Ganti dengan foto asli sebelum situs dipublikasikan. Perbarui nomor WhatsApp di `site.config.ts`.
