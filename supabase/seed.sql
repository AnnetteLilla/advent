-- Jógás adventi kalendárium – a 2026-os évad 24 napja
-- Futtatás a schema.sql után: Supabase Dashboard → SQL Editor → Run
-- Újrafuttatható: a meglévő napokat felülírja.

insert into public.calendar_days (season, day, week, title, kind, minutes, steps, intention) values
  (2026, 1, 1, 'Hegy póz', 'Póz', 5, array['Állj csípőszélességű terpeszben, talpad egyenletesen terheld.', 'Hosszítsd meg a gerinced, a vállad engedd le.', 'Végezz 10 lassú, tudatos légzést.'], 'Megérkezem.'),
  (2026, 2, 1, 'Macska–tehén', 'Mozgás', 5, array['Kezek a vállak alatt, térdek a csípő alatt.', 'Belégzésre homoríts, kilégzésre domboríts.', 'Ismételd 2 percig a légzésed ritmusában.'], 'Rugalmasság.'),
  (2026, 3, 1, 'Lefelé néző kutya', 'Póz', 5, array['Négykézlábról emeld fel a csípőd.', 'A térd lehet hajlított, a gerinc a fontos.', 'Tartsd 5 légzésig, pihenj gyermekpózban, ismételd 3×.'], 'Türelem.'),
  (2026, 4, 1, 'Gyermekpóz zenével', 'Pihenés', 7, array['Térdelj, ülj a sarkadra, hajolj előre.', 'Homlok a talajon vagy egy párnán.', 'Tegyél fel egy kedvenc nyugodt dalt, és maradj végig.'], 'Elengedés.'),
  (2026, 5, 1, 'Harcos I.', 'Póz', 6, array['Lépj hátra egy nagyot, a hátsó talp kissé kifelé fordul.', 'Hajlítsd az első térdet, karok a fejed fölé.', '5 légzés oldalanként, kétszer.'], 'Bátorság.'),
  (2026, 6, 1, 'Hasi légzés', 'Légzés', 5, array['Feküdj hanyatt, egyik kezed a hasadon.', 'Belégzésre emelkedjen a has, kilégzésre süllyedjen.', 'Számolj négyig be, hatig ki, 5 percig.'], 'Nyugalom.'),
  (2026, 7, 1, 'Kíméletes reggeli flow', 'Flow', 10, array['Macska–tehén 1 perc.', 'Lefelé néző kutya → előrehajlás → hegy póz, 3 kör.', 'Zárd 1 perc csendes üléssel.'], 'Lendület.'),
  (2026, 8, 2, 'Napüdvözlet A', 'Flow', 8, array['Hegy póz, karok fel, előrehajlás.', 'Plank, lassú leengedés, kobra, lefelé néző kutya.', 'Lépj előre, emelkedj fel. 3 kör.'], 'Melegség.'),
  (2026, 9, 2, 'Harcos II. és oldalszög', 'Póz', 8, array['Széles terpesz, első térd hajlik, karok vállmagasságban.', '5 légzés után az alsó alkar a combra, a felső kar átnyúlik.', 'Mindkét oldalra kétszer.'], 'Erő.'),
  (2026, 10, 2, 'Csónak póz', 'Erősítés', 6, array['Ülj, térdek hajlítva, dőlj kicsit hátra.', 'Emeld fel a lábfejeket, karok előre.', '5×5 légzés, közte pihenő.'], 'Kitartás.'),
  (2026, 11, 2, 'Szék póz', 'Póz', 5, array['Hegy pózból ülj le egy képzeletbeli székre.', 'Súly a sarkakon, karok fel.', '3× 5 légzés.'], 'Stabilitás.'),
  (2026, 12, 2, 'Tűzlégzés', 'Légzés', 5, array['Ülj egyenes háttal.', 'Rövid, aktív kilégzések orron át, a belégzés magától jön.', '3× 30 másodperc, közte nyugodt légzés. Szédülésnél állj le.'], 'Energia.'),
  (2026, 13, 2, 'Plank-variációk', 'Erősítés', 8, array['Magas plank 30 mp.', 'Alkar plank 30 mp.', 'Oldalsó plank 20–20 mp. Ismételd 2×.'], 'Fókusz.'),
  (2026, 14, 2, 'Erősítő flow', 'Flow', 15, array['2 kör napüdvözlet.', 'Harcos I. → Harcos II. → oldalszög mindkét oldalon.', 'Csónak póz 3×, zárás gyermekpózban.'], 'Belső tűz.'),
  (2026, 15, 3, 'Szfinx és kobra', 'Póz', 6, array['Hason fekve alkarra támaszkodj (szfinx), 1 perc.', 'Tenyerekre váltva emeld a mellkasod (kobra), 5 légzés.', 'Ismételd 3×.'], 'Nyitottság.'),
  (2026, 16, 3, 'Galamb póz', 'Póz', 8, array['Lefelé néző kutyából hozd előre a jobb térdet.', 'Hátsó láb hosszan nyújtva, csípő a talaj felé.', '1–2 perc oldalanként, párna a csípő alá.'], 'Könnyedség.'),
  (2026, 17, 3, 'Háromszög', 'Póz', 6, array['Széles terpesz, nyújtott lábak.', 'Nyúlj előre, majd engedd le a kezed a sípcsontra.', '5 légzés oldalanként, kétszer.'], 'Tágasság.'),
  (2026, 18, 3, 'Híd póz', 'Póz', 6, array['Hanyatt, talpak a földön, csípőszélességben.', 'Emeld fel a csípőd, kezek a test mellett.', '5×5 légzés, lassú leengedéssel.'], 'Bizalom.'),
  (2026, 19, 3, 'Váltott orrlyukas légzés', 'Légzés', 6, array['Jobb hüvelykujj zárja a jobb orrlyukat, belégzés balon.', 'Gyűrűsujj zárja a balt, kilégzés jobbon.', 'Belégzés jobbon, kilégzés balon. 5 perc.'], 'Egyensúly.'),
  (2026, 20, 3, 'Teve póz', 'Póz', 6, array['Térdelj, kezek a derékon.', 'Emeld a mellkasod, óvatosan hajolj hátra.', '3× 3–5 légzés, utána gyermekpóz.'], 'Szívnyitás.'),
  (2026, 21, 3, 'Nyitó flow', 'Flow', 15, array['Macska–tehén, majd szfinx és kobra.', 'Galamb póz mindkét oldalon.', 'Híd 3×, zárás hanyatt fekve.'], 'Szabadság.'),
  (2026, 22, 4, 'Lábak a falon', 'Pihenés', 10, array['Ülj oldalt a fal mellé, fordulj hanyatt.', 'Lábak fel a falra, karok lazán.', 'Maradj 5–10 percig, csukott szemmel.'], 'Pihenés.'),
  (2026, 23, 4, 'Testpásztázó relaxáció', 'Relaxáció', 15, array['Feküdj kényelmesen, takarózz be.', 'Haladj figyelmeddel a lábujjaktól a fejtetőig.', 'Minden testrészt engedj el egy kilégzéssel.'], 'Csend.'),
  (2026, 24, 4, 'Gyertyafényes meditáció', 'Meditáció', 10, array['Gyújts gyertyát, ülj le vele szemben.', 'Nézd a lángot 3 percig, majd csukd be a szemed.', 'Gondolj három dologra az évből, amiért hálás vagy.'], 'Hála.')
on conflict (season, day) do update set
  week = excluded.week, title = excluded.title, kind = excluded.kind,
  minutes = excluded.minutes, steps = excluded.steps, intention = excluded.intention;

-- OPCIONÁLIS TESZTELÉSHEZ: a 2026-os tartalom másolata 2025-ös évadként.
-- A korábbi évad minden napja nyitva van, így a ?teszt címmel december előtt is kipróbálható.
-- insert into public.calendar_days (season, day, week, title, kind, minutes, steps, intention)
-- select 2025, day, week, title, kind, minutes, steps, intention from public.calendar_days where season = 2026
-- on conflict (season, day) do nothing;
