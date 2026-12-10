# Kvízová aréna

Arkádový kvíz na učenie sa zo zadaných otázok. Hráš proti 10 botom, za správne odpovede zbieraš coiny a míňaš ich v shope.

- Frontend: statická stránka (`index.html`, `qs.json`) na GitHub Pages
- Backend: Supabase (auth cez magic link, tabuľka `players`, funkcia `leaderboard`)
- Bez vyplneného `config.js` hra beží offline a ukladá iba do localStorage.

## Nastavenie

1. **GitHub Pages:** Settings → Pages → Source: *Deploy from a branch* → `main` / `/ (root)`.
   Stránka bude na `https://richard190104.github.io/quiz-arena/`.
2. **Supabase:** nový projekt → SQL Editor → spusti `supabase/schema.sql`.
3. **Auth:** Authentication → URL Configuration
   - Site URL: `https://richard190104.github.io/quiz-arena/`
   - Redirect URLs: pridaj tú istú adresu (a prípadne `http://localhost:8000/` na lokálny vývoj).
4. **Kľúče:** do `config.js` daj Project URL a anon/publishable key (Project Settings → API). Nikdy nie `service_role`.

## Lokálny vývoj

```sh
python3 -m http.server 8000
```

## Dáta

`qs.json` obsahuje iba zelené (vybrané, očíslované) otázky z Google tabuľky „Zadané otázky“ (záložka *otázky*, stĺpec Poznámka je číslo).
