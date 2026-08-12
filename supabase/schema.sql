  -- Jalankan seluruh skrip ini pada Supabase SQL Editor.
  create table if not exists public.trips (
   id uuid primary key default gen_random_uuid(), nama text not null, slug text not null unique,
   deskripsi text not null, itinerary jsonb not null default '[]'::jsonb, harga numeric not null check (harga > 0),
   kategori text not null default 'paket' check (kategori in ('paket','custom')),
   fasilitas text[] not null default '{}', foto_url text[] not null default '{}', created_at timestamptz not null default now()
  );
  alter table public.trips enable row level security;
  drop policy if exists "Trip dapat dibaca publik" on public.trips;
  create policy "Trip dapat dibaca publik" on public.trips for select using (true);
  drop policy if exists "Admin dapat mengelola trip" on public.trips;
  create policy "Admin dapat mengelola trip" on public.trips for all to authenticated using (true) with check (true);
  
  -- Pengaturan situs yang dapat diubah admin, misalnya nomor WhatsApp reservasi.
  create table if not exists public.site_settings (
   key text primary key,
   value text not null,
   updated_at timestamptz not null default now()
  );
  insert into public.site_settings (key, value) values ('whatsapp', '6281234567890') on conflict (key) do nothing;
  alter table public.site_settings enable row level security;
  drop policy if exists "Pengaturan dapat dibaca publik" on public.site_settings;
  create policy "Pengaturan dapat dibaca publik" on public.site_settings for select using (true);
  drop policy if exists "Admin dapat mengelola pengaturan" on public.site_settings;
  create policy "Admin dapat mengelola pengaturan" on public.site_settings for all to authenticated using (true) with check (true);
  
  -- Promo adalah trip biasa yang diberi flag ini; dapat dikelola dari form Trip.
  alter table public.trips add column if not exists is_promo boolean not null default false;
  alter table public.trips add column if not exists promo_label text;
  
  -- Bucket foto: jalankan ini sekali (atau buat manual dari Storage dengan nama trip-images dan opsi Public).
  insert into storage.buckets (id, name, public) values ('trip-images', 'trip-images', true)
  on conflict (id) do update set public = true;
  
  -- Hanya user yang sudah login boleh mengunggah/mengelola foto.
  drop policy if exists "Foto trip dapat dibaca publik" on storage.objects;
  create policy "Foto trip dapat dibaca publik" on storage.objects for select using (bucket_id = 'trip-images');
  drop policy if exists "Admin dapat unggah foto" on storage.objects;
  create policy "Admin dapat unggah foto" on storage.objects for insert to authenticated with check (bucket_id = 'trip-images');
  drop policy if exists "Admin dapat mengubah foto" on storage.objects;
  create policy "Admin dapat mengubah foto" on storage.objects for update to authenticated using (bucket_id = 'trip-images');
  drop policy if exists "Admin dapat hapus foto" on storage.objects;
  create policy "Admin dapat hapus foto" on storage.objects for delete to authenticated using (bucket_id = 'trip-images');
