-- Jógás adventi kalendárium – Supabase séma
-- Futtatás: Supabase Dashboard → SQL Editor → Run

-- 1) PROFILOK ---------------------------------------------------------------
-- A bejelentkezést (e-mail, jelszó, magic link) a beépített auth.users kezeli.
-- Ide csak az alkalmazás saját, nem érzékeny adatai kerülnek.
create table public.profiles (
  id            uuid primary key references auth.users(id) on delete cascade,
  display_name  text check (char_length(display_name) <= 60),
  timezone      text not null default 'Europe/Budapest',
  created_at    timestamptz not null default now()
);

-- Regisztrációkor automatikusan létrejön a profil
create function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  insert into public.profiles (id, display_name)
  values (new.id, new.raw_user_meta_data->>'display_name');
  return new;
end $$;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- 2) A KALENDÁRIUM NAPJAI (tartalom) ---------------------------------------
-- A season (év) miatt jövőre ugyanez a séma új tartalommal újrahasznosítható.
create table public.calendar_days (
  season     smallint not null,                      -- pl. 2026
  day        smallint not null check (day between 1 and 24),
  week       smallint not null check (week between 1 and 4),
  title      text not null,
  kind       text not null,                          -- Póz, Flow, Légzés, Pihenés…
  minutes    smallint not null check (minutes > 0),
  steps      text[] not null,
  intention  text,                                   -- „a nap szava”
  primary key (season, day)
);

-- 3) HALADÁS ---------------------------------------------------------------
-- Felhasználónként és naponként egy sor: mikor nyitotta ki, mikor végezte el.
create table public.day_progress (
  user_id       uuid not null references public.profiles(id) on delete cascade,
  season        smallint not null,
  day           smallint not null,
  opened_at     timestamptz not null default now(),
  completed_at  timestamptz,                         -- null = kinyitotta, de még nem végezte el
  primary key (user_id, season, day),
  foreign key (season, day) references public.calendar_days(season, day) on delete cascade
);

create index day_progress_season_day_idx on public.day_progress (season, day);

-- 4) JOGOSULTSÁGOK (Row Level Security) ------------------------------------
alter table public.profiles       enable row level security;
alter table public.calendar_days  enable row level security;
alter table public.day_progress   enable row level security;

-- Profil: mindenki csak a sajátját látja és módosítja
create policy "own profile read"   on public.profiles for select using (auth.uid() = id);
create policy "own profile update" on public.profiles for update using (auth.uid() = id);

-- Tartalom: bejelentkezett felhasználó csak a már kinyílt napokat olvashatja
-- (budapesti idő szerint; egy korábbi év minden napja olvasható)
create policy "unlocked days" on public.calendar_days for select to authenticated
using (
  season < extract(year from now() at time zone 'Europe/Budapest')
  or (
    season = extract(year from now() at time zone 'Europe/Budapest')
    and extract(month from now() at time zone 'Europe/Budapest') = 12
    and day <= extract(day from now() at time zone 'Europe/Budapest')
  )
);

-- Haladás: csak a saját sorok, és csak már kinyílt napra lehet írni
create policy "own progress read"   on public.day_progress for select using (auth.uid() = user_id);
create policy "own progress insert" on public.day_progress for insert with check (
  auth.uid() = user_id
  and exists (select 1 from public.calendar_days c where c.season = day_progress.season and c.day = day_progress.day)
);
create policy "own progress update" on public.day_progress for update using (auth.uid() = user_id);
create policy "own progress delete" on public.day_progress for delete using (auth.uid() = user_id);

-- 5) OPCIONÁLIS: közös statisztika, név nélkül ---------------------------------
-- Pl. „ma 12-en jógáztak” – csak darabszámot ad vissza, személyes adatot nem.
create function public.day_stats(p_season smallint)
returns table (day smallint, completed bigint)
language sql security definer set search_path = public stable as $$
  select day, count(*) filter (where completed_at is not null)
  from public.day_progress
  where season = p_season
  group by day
  order by day;
$$;

grant execute on function public.day_stats(smallint) to authenticated;
