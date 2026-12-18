-- Jalankan di Supabase: SQL Editor > New query > Run

create table if not exists public.admins (
  user_id uuid primary key references auth.users(id) on delete cascade
);

create table if not exists public.site_settings (
  id int primary key default 1 check (id = 1),
  title text, tagline text, wa text, bank text, rek text, an text, hero_url text,
  updated_at timestamptz default now()
);
insert into public.site_settings (id) values (1) on conflict do nothing;

create or replace function public.is_admin() returns boolean
language sql security definer set search_path = public stable as $$
  select exists (select 1 from public.admins where user_id = auth.uid())
$$;

alter table public.admins enable row level security;
alter table public.site_settings enable row level security;

drop policy if exists "admin lihat dirinya" on public.admins;
create policy "admin lihat dirinya" on public.admins for select to authenticated using (user_id = auth.uid());

drop policy if exists "semua boleh baca pengaturan" on public.site_settings;
create policy "semua boleh baca pengaturan" on public.site_settings for select to anon, authenticated using (true);
drop policy if exists "hanya admin ubah pengaturan" on public.site_settings;
create policy "hanya admin ubah pengaturan" on public.site_settings for update to authenticated
  using (public.is_admin()) with check (public.is_admin());

-- Penyimpanan foto
insert into storage.buckets (id, name, public) values ('site', 'site', true) on conflict (id) do nothing;
drop policy if exists "semua boleh lihat foto" on storage.objects;
create policy "semua boleh lihat foto" on storage.objects for select using (bucket_id = 'site');
drop policy if exists "admin unggah foto" on storage.objects;
create policy "admin unggah foto" on storage.objects for insert to authenticated with check (bucket_id = 'site' and public.is_admin());
drop policy if exists "admin ubah foto" on storage.objects;
create policy "admin ubah foto" on storage.objects for update to authenticated using (bucket_id = 'site' and public.is_admin());
drop policy if exists "admin hapus foto" on storage.objects;
create policy "admin hapus foto" on storage.objects for delete to authenticated using (bucket_id = 'site' and public.is_admin());

-- SETELAH membuat user admin di Authentication > Users, jadikan dia admin (ganti emailnya):
-- insert into public.admins (user_id) select id from auth.users where email = 'admin@contoh.com';
