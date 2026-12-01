-- Promóciós levelekhez adott (önkéntes) hozzájárulás rögzítése
-- Futtatás egyszer, a 002_nev_adatkezeles.sql után: Supabase Dashboard → SQL Editor → Run

-- 1) Új oszlopok: jelenlegi állapot és az utolsó változás időpontja
alter table public.profiles
  add column if not exists marketing_consent     boolean not null default false,
  add column if not exists marketing_consent_at  timestamptz;

-- 2) Regisztrációkor a hozzájárulás is bekerül (ha bejelölte)
create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = public as $$
declare
  mk boolean := coalesce((new.raw_user_meta_data->>'marketing_consent') = 'true', false);
begin
  insert into public.profiles (id, display_name, privacy_accepted_at, privacy_version, marketing_consent, marketing_consent_at)
  values (
    new.id,
    nullif(left(trim(new.raw_user_meta_data->>'display_name'), 60), ''),
    case when (new.raw_user_meta_data->>'privacy_accepted') = 'true' then now() end,
    left(new.raw_user_meta_data->>'privacy_version', 20),
    mk,
    case when mk then now() end
  );
  return new;
end $$;

-- 3) Megadás vagy visszavonás bejelentkezés után (csak a saját profilra)
create or replace function public.set_marketing_consent(p_consent boolean)
returns void language plpgsql security definer set search_path = public as $$
begin
  if auth.uid() is null then
    raise exception 'Nincs bejelentkezve';
  end if;
  update public.profiles
     set marketing_consent    = coalesce(p_consent, false),
         marketing_consent_at = now()
   where id = auth.uid();
end $$;

revoke all on function public.set_marketing_consent(boolean) from public, anon;
grant execute on function public.set_marketing_consent(boolean) to authenticated;

-- 4) A hírlevélküldéshez: azok, akik jelenleg hozzájárultak
--    (csak a Supabase felületéről / service kulccsal olvasható, a weboldalról nem)
create or replace view public.marketing_subscribers
with (security_invoker = true) as
select u.email, p.display_name, p.marketing_consent_at
from public.profiles p
join auth.users u on u.id = p.id
where p.marketing_consent;

revoke all on public.marketing_subscribers from anon, authenticated;
