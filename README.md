# Jógás adventi kalendárium

Interaktív adventi kalendárium: december 1. és 24. között minden nap kinyílik egy ablak egy rövid jógagyakorlattal (póz, flow, légzés vagy relaxáció, 5–20 perc). A felhasználók e-mailes belépő linkkel jelentkeznek be, a haladásuk a Supabase-ben tárolódik, így minden eszközükön megmarad.

## Felépítés

| Fájl | Szerep |
|---|---|
| `index.html` | A teljes felület (HTML, CSS, JS), build lépés nélkül |
| `api/config.js` | Vercel függvény: a Supabase URL-t és a nyilvános kulcsot adja át az oldalnak a környezeti változókból |
| `supabase/schema.sql` | Táblák (`profiles`, `calendar_days`, `day_progress`), trigger, RLS szabályok |
| `supabase/seed.sql` | A 2026-os évad 24 napjának tartalma |
| `supabase/migrations/002_nev_adatkezeles.sql` | Név és az Adatkezelési Tájékoztató elfogadásának rögzítése |
| `supabase/migrations/003_promocios_hozzajarulas.sql` | Önkéntes hozzájárulás promóciós levelekhez, visszavonással; `marketing_subscribers` nézet |

## Beállítás

### 1. Supabase

1. SQL Editor → futtasd a `supabase/schema.sql`-t, a `supabase/migrations/002_nev_adatkezeles.sql`-t, a `003_promocios_hozzajarulas.sql`-t, majd a `supabase/seed.sql`-t.
2. Storage → a `Data` bucket legyen **Public**, és benne az `Adatkezeles.pdf` – erre mutat a belépő űrlap linkje. (Más cím esetén add meg a Vercelben a `PRIVACY_URL` változót.)
3. Authentication → URL Configuration:
   - **Site URL:** az éles cím, pl. `https://advent.vercel.app`
   - **Redirect URLs:** az éles cím `/**` végződéssel, és az előnézetekhez a Vercel mintája, pl. `https://*-fontana1.vercel.app/**`
4. Authentication → Providers → Email: legyen bekapcsolva (a magic link ezt használja).

### 2. Vercel

Settings → Environment Variables (Production **és** Preview környezetre is):

- `SUPABASE_URL` – Project Settings → API → Project URL
- `SUPABASE_ANON_KEY` – Project Settings → API → anon / publishable key

> A `service_role` kulcsot soha ne add meg itt: az megkerüli a jogosultsági szabályokat.

A változók módosítása után indíts új deploymentet (Deployments → Redeploy).

## Működés

- Az ajtók a **budapesti idő** szerint nyílnak; a szerver (RLS) csak a már kinyílt napok tartalmát adja ki, és csak ezekhez enged haladást rögzíteni.
- Belépéskor kötelező a név és az Adatkezelési Tájékoztató elfogadása; az elfogadás időpontja (szerveridő) és verziója a `profiles` táblába kerül. Új tájékoztatónál emeld a `PRIVACY_VERSION` értékét az `index.html`-ben.
- A promóciós levelekhez adott hozzájárulás önkéntes: a belépésnél külön, nem kötelező jelölőnégyzet, belépés után a fejlécben ki-be kapcsolható. A hozzájárulók listája a `marketing_subscribers` nézetben (csak a Supabase felületéről érhető el).
- Egy nap megnyitása rögzíti az `opened_at`, a „Kész vagyok” gomb a `completed_at` időpontot.
- **Tesztmód:** a `?teszt` végű cím (pl. `https://…/?teszt`) az előző évadot tölti be, amely teljesen nyitva van. Ehhez futtasd a `seed.sql` végén lévő, kikommentezett másolási blokkot.
- A gyakorlatok szövegét a Supabase Table Editorban, a `calendar_days` táblában szerkesztheted; újratelepítés nem kell.

> A gyakorlatok általános, mintajellegű leírások. Fájdalom esetén hagyd ki a pózt; várandósság vagy sérülés esetén kérdezz jógaoktatót.
