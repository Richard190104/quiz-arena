# Kvízová aréna

Arkádový kvíz na učenie sa zo zadaných otázok. Hráš proti 10 botom (rebríček ťa zaradí medzi nich), za správne odpovede zbieraš coiny a míňaš ich v shope.

- Frontend: statická stránka (`index.html`, `qs.json`) na GitHub Pages
- Backend: Supabase, jeden riadok `game_state` (id `main`) s celým stavom hry, bez prihlásenia
- Bez vyplneného `config.js` hra beží offline a ukladá iba do localStorage.

## Nastavenie

1. **GitHub Pages:** Settings → Pages → Source: *Deploy from a branch* → `main` / `/ (root)`.
   Stránka bude na `https://richard190104.github.io/quiz-arena/`.
2. **Supabase:** nový projekt → SQL Editor → spusti `supabase/schema.sql`.
3. **Kľúče:** do `config.js` daj Project URL a anon/publishable key (Project Settings → API). Nikdy nie `service_role`.

## Lokálny vývoj

```sh
python3 -m http.server 8000
```

## Dáta

`qs.json` obsahuje iba zelené (vybrané, očíslované) otázky z Google tabuľky „Zadané otázky“ (záložka *otázky*, stĺpec Poznámka je číslo).
