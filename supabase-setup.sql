-- =========================================================
--  Mis Mundos · configuración de la base de datos
--  Copia TODO este archivo en Supabase → SQL Editor → Run
--  (Puedes ejecutarlo más de una vez sin problema.)
-- =========================================================

-- 1) Tu bitácora: una fila por cuenta, con todos tus datos
create table if not exists public.bitacora (
  user_id    uuid primary key references auth.users(id) on delete cascade,
  data       jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.bitacora enable row level security;

drop policy if exists "solo yo leo mi bitacora"   on public.bitacora;
drop policy if exists "solo yo creo mi bitacora"  on public.bitacora;
drop policy if exists "solo yo edito mi bitacora" on public.bitacora;

create policy "solo yo leo mi bitacora" on public.bitacora
  for select to authenticated using (auth.uid() = user_id);
create policy "solo yo creo mi bitacora" on public.bitacora
  for insert to authenticated with check (auth.uid() = user_id);
create policy "solo yo edito mi bitacora" on public.bitacora
  for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

grant select, insert, update on public.bitacora to authenticated;

-- 2) Latido: una tabla mínima que el robot de GitHub consulta
--    cada pocos días para que tu proyecto no se pause.
--    No contiene nada tuyo.
create table if not exists public.latido (
  id   int primary key,
  nota text
);
insert into public.latido (id, nota) values (1, 'Mis Mundos sigue despierta')
  on conflict (id) do nothing;

alter table public.latido enable row level security;
drop policy if exists "el latido se puede leer" on public.latido;
create policy "el latido se puede leer" on public.latido for select using (true);
grant select on public.latido to anon, authenticated;

-- 3) Imágenes: carpeta privada; cada cuenta solo ve su propia carpeta
insert into storage.buckets (id, name, public)
  values ('imagenes', 'imagenes', false)
  on conflict (id) do nothing;

drop policy if exists "ver mis imagenes"    on storage.objects;
drop policy if exists "subir mis imagenes"  on storage.objects;
drop policy if exists "cambiar mis imagenes" on storage.objects;
drop policy if exists "borrar mis imagenes" on storage.objects;

create policy "ver mis imagenes" on storage.objects
  for select to authenticated
  using (bucket_id = 'imagenes' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "subir mis imagenes" on storage.objects
  for insert to authenticated
  with check (bucket_id = 'imagenes' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "cambiar mis imagenes" on storage.objects
  for update to authenticated
  using (bucket_id = 'imagenes' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "borrar mis imagenes" on storage.objects
  for delete to authenticated
  using (bucket_id = 'imagenes' and (storage.foldername(name))[1] = auth.uid()::text);
