-- Név és Adatkezelési Tájékoztató elfogadásának rögzítése
-- Futtatás egyszer, a schema.sql után: Supabase Dashboard → SQL Editor → Run

-- 1) Új oszlopok a profilban
alter table public.profiles
  add column if not exists privacy_accepted_at timestamptz,
  add column if not exists privacy_version     text;

-- 2) Regisztrációkor a név és az elfogadás is bekerül.
--    Az időpontot a szerver órája adja (now()), nem a böngésző.
create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  insert into public.profiles (id, display_name, privacy_accepted_at, privacy_version)
  values (
    new.id,
    nullif(left(trim(new.raw_user_meta_data->>'display_name'), 60), ''),
    case when (new.raw_user_meta_data->>'privacy_accepted') = 'true' then now() end,
    left(new.raw_user_meta_data->>'privacy_version', 20)
  );
  return new;
end $$;

-- 3) Visszatérő felhasználó: belépés után a saját nevét és az elfogadást frissíti.
--    Csak a bejelentkezett felhasználó saját sorát módosíthatja.
create or replace function public.accept_privacy(p_display_name text, p_version text)
returns void language plpgsql security definer set search_path = public as $$
begin
  if auth.uid() is null then
    raise exception 'Nincs bejelentkezve';
  end if;
  update public.profiles
     set display_name        = coalesce(nullif(left(trim(p_display_name), 60), ''), display_name),
         privacy_accepted_at = now(),
         privacy_version     = left(p_version, 20)
   where id = auth.uid();
end $$;

revoke all on function public.accept_privacy(text, text) from public, anon;
grant execute on function public.accept_privacy(text, text) to authenticated;
