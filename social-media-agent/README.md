# Agent social media Heimy

Jeden agent do wszystkich marek i klientów, które prowadzi Heima. Nie zastępuje skilli marek (Heima, Jasmin Garden, imoo, NFP, Polpharma, Nefryt/Topaz, Ciałozmienna), tylko z nich korzysta: wie, która marka ma który kalendarz, kto akceptuje, czego brakuje do publikacji, i pilnuje, żeby nic nie wyszło bez zgody.

## Co umie

| Powiedz | Co się dzieje |
|---|---|
| „Co wisi u wszystkich klientów?” | przegląd wszystkich kalendarzy: po terminie, ten tydzień i braki, czeka na klienta, dziury, cisza, kolejka u grafików |
| „Zaplanuj grudzień dla NFP” | plan miesiąca z rotacją według skilla marki, po akceptacji zapis do kalendarza jako „pomysł” |
| „Napisz posty na przyszły tydzień dla Jasmin Garden” | copy przez skill marki, zapis w kalendarzu, statusy |
| „Przygotuj to do akceptacji klienta” | szkic maila w Gmailu z postami i pytaniami o rzeczy do potwierdzenia (nic nie wysyła) |
| „Wrzuć zaakceptowane do Postiza” | szkice w Postizie, lista do zatwierdzenia, planowanie dopiero po „tak”, potem odhaczenie w kalendarzu |
| „Raport za listopad dla Ciałozmiennej” | plan vs wykonanie, wyniki z Postiza, trzy posty do nauki, decyzje na kolejny miesiąc, Google Doc |
| *(wklejony komentarz albo zrzut)* | klasyfikacja, szkic odpowiedzi w głosie marki albo eskalacja z holding statement |
| „Mamy nowego klienta…” | profil marki, kalendarz w standardzie, propozycja skilla głosu |

## Z czego się składa

```
social-media-agent/
├── .claude-plugin/plugin.json      manifest wtyczki
├── agents/social-media-manager.md  agent do długich zadań na wielu markach
├── skills/social-agent/
│   ├── SKILL.md                    dyspozytor: rozpoznaje markę i zadanie, zasady stałe
│   ├── procesy/                    przegląd, plan, produkcja, publikacja, raport, community, nowa marka
│   ├── references/                 statusy, kanały, filtr jakości, preteksty (daty)
│   └── marki/                      lokalna kopia awaryjna (poza repo; profile żyją na Dysku Google)
└── scripts/pakuj.sh                buduje paczki do instalacji
```

**Profil marki** (dokument Google w prywatnym folderze „Agent social media – profile marek”, nie w repo) mówi, gdzie jest kalendarz i jak czytać jego kolumny i statusy, który skill pisze copy, kto akceptuje, rytm, czerwone linie, jak publikujemy i co raportujemy. Głos i fakty zostają w skillach marek, profil ich nie dubluje.

## Instalacja

1. Zbuduj paczki: `bash scripts/pakuj.sh` → `dist/heima-social-agent.plugin` i `dist/social-agent.zip`.
2. Wybierz miejsce:
   - **Cowork:** przeciągnij `heima-social-agent.plugin` do rozmowy i zaakceptuj.
   - **Claude Code:** `claude --plugin-dir ./social-media-agent` (sesja) albo zainstaluj z paczki.
   - **claude.ai:** Ustawienia → Możliwości → Skille → wgraj `social-agent.zip` (sam skill, bez agenta — działa tak samo, tylko w jednej rozmowie).
3. Agent potrzebuje tych samych konektorów co skille marek: Google Sheets, Google Drive, Gmail (szkice), Figma; do publikacji Postiz (`postiz auth:login` albo `POSTIZ_API_KEY`).

## Przegląd co tydzień

W Cowork albo w Claude Code ustaw zadanie cykliczne, np. w poniedziałek o 9:30, z treścią: „Uruchom skill social-agent: przegląd »co wisi« dla wszystkich aktywnych marek”. Agent tylko czyta kalendarze i oddaje listę. Niczego nie zmienia bez prośby.

## Co jest do uzupełnienia

Profile mają pola `[DO UZUPEŁNIENIA]` — agent je zgłasza i nie zgaduje. Najważniejsze:

- kalendarze w Google Sheets dla imoo, NFP, Ciałozmiennej i Nefrytu/Topazu (bez nich przegląd tych marek jest niepełny),
- grupy i konta w Postizie dla każdej marki,
- osoby akceptujące po stronie klientów,
- Nowy Walendów i Sono Development: bank faktów spisany z opublikowanych postów czeka na potwierdzenie z klientem (cena 790 vs 799 tys. zł, czas dojazdu), warto zbudować skill głosu.

Najprościej: „uzupełnijmy profil imoo” — agent przejdzie listę luk.

## Bezpieczeństwo

- Publikacja, planowanie w Postizie, maile do klientów i odpowiedzi na komentarze zawsze czekają na wyraźne „tak” do konkretnej listy.
- Agent nie kasuje wierszy w kalendarzach i nie ustawia „opublikowane” bez linku.
- Repozytorium jest publiczne, więc profile marek (ID arkuszy, osoby, dane operacyjne) są w `.gitignore`. W gicie jest szablon i cała logika. Pełna paczka z profilami powstaje lokalnie przez `scripts/pakuj.sh`.
