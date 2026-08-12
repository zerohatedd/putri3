# 3Putri Travel

Website travel berbasis Next.js 14, Tailwind CSS, Framer Motion, dan Supabase.

## Menjalankan proyek

```bash
cp .env.example .env.local
npm install
npm run dev
```

Isi variabel Supabase di `.env.local`, kemudian ikuti [Panduan Admin](./PANDUAN-ADMIN.md). Skema database tersedia di `supabase/schema.sql`.

## Catatan sebelum go-live

- Ganti nomor WhatsApp dan kontak pada `site.config.ts`.
- Ganti semua foto Unsplash placeholder dengan foto asli perjalanan. Placeholder saat ini berada di `lib/trips.ts` dan halaman beranda.
- Tambahkan domain deployment ke Supabase Auth URL Configuration untuk alur reset password.
