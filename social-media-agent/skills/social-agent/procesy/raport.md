# Raport miesięczny dla klienta

Cel: klient w pięć minut wie, co wyszło, co zadziałało, czego się nauczyliśmy i co robimy dalej. Raport ma bronić decyzji na kolejny miesiąc, nie liczyć lajków.

## 1. Zakres

Marka i okres. Domyślnie: poprzedni miesiąc kalendarzowy. Wersja: **dla klienta** (domyślna) albo **wewnętrzna** (na prośbę: szczerzej o procesie, opóźnieniach po obu stronach, obciążeniu zespołu).

## 2. Dane

Zbierz, zanim cokolwiek napiszesz:

1. **Kalendarz:** wpisy z datą w okresie. Policz: zaplanowane / opublikowane / odpuszczone (z powodami) / przesunięte. Dla opublikowanych: kanał, format, temat, cel lub wyróżnik, link.
2. **Postiz** (jeśli marka przez niego publikuje): `postiz analytics:platform <id> -d <dni>` dla każdego kanału (obserwujący, zasięg/wyświetlenia, reakcje, komentarze, według tego, co zwraca), `postiz analytics:post <id>` dla opublikowanych postów. `{"missing": true}` → procedura z skilla `postiz` (`posts:missing`, `posts:connect`).
3. **Płatne działania na Meta** (jeśli profil mówi, że marka ma kampanie, a narzędzia Meta Ads są podłączone): wydatek, zasięg, wyniki według celu kampanii. Organiki i płatnych nie sumujesz w jedną liczbę.
4. **Eksporty od Piotrka** (CSV z Meta Business Suite, LinkedIn, TikTok): jeśli je wkleja, są źródłem pierwszego wyboru dla swoich kanałów.
5. **Poprzedni raport** (jeśli jest w folderze z profilu): rekomendacje, które wtedy padły. Sprawdzasz, co z nich zrobiono.

Nie wymyślasz liczb. Brak danych dla kanału → w raporcie „brak danych: …” i skąd je wziąć. Nie liczysz wskaźników, których źródło nie podaje (np. ER), chyba że masz obie składowe; wtedy podajesz wzór.

## 3. Struktura

```
[Marka] — social media, [miesiąc rok]

1. Najważniejsze
   Dwa–trzy zdania: co wyszło, co zadziałało najlepiej i dlaczego, co zmieniamy.

2. Plan i wykonanie
   Zaplanowane N · opublikowane N · odpuszczone N (powody) · przesunięte N.
   Rekomendacje z poprzedniego miesiąca: co zrobiliśmy, czego nie i dlaczego.

3. Wyniki per kanał
   Tabela: kanał · obserwujący (zmiana) · zasięg / wyświetlenia · reakcje · komentarze · udostępnienia/zapisy.
   Pod tabelą jedno zdanie na kanał, co z tego wynika.

4. Trzy posty, z których się uczymy
   Najlepszy, najsłabszy i jeden zaskakujący. Przy każdym: link, liczby, jedno zdanie hipotezy, dlaczego (temat, format, otwarcie, godzina), z zaznaczeniem, że to hipoteza.

5. Wnioski
   Dwa–cztery, każdy oparty na danych z punktów 2–4.

6. Na kolejny miesiąc
   Dwie–cztery konkretne decyzje: co robimy więcej, czego mniej, co testujemy i jak poznamy wynik.

7. Źródła i braki danych
```

## 4. Język

- Według profilu: forma zwracania się do klienta, poziom formalności. Głos agencji, nie głos marki.
- Liczby z jednostką i okresem porównania („+38 obserwujących względem października”). Procent tylko przy podanej bazie.
- Bez słów-wydmuszek: „świetne wyniki”, „rekordowy”, „dynamiczny wzrost”. Liczba mówi sama.
- Słabe wyniki nazywasz wprost i od razu mówisz, co z nimi robimy.
- Tekst przepuść przez `references/jakosc.md`.

## 5. Oddanie

1. Najpierw w czacie: punkt 1 i tabela z punktu 3, do przeglądu przez Piotrka.
2. Po akceptacji: Google Doc w folderze raportów z profilu (`create_file` z `textContent` i `contentMimeType: "text/plain"`, Drive zamienia na dokument), tytuł `[Marka] — raport social media — RRRR-MM`. Brak folderu w profilu → zapytaj, gdzie, albo oddaj w czacie.
3. Raportu nie wysyłasz i nie udostępniasz klientowi. Na prośbę: szkic maila w Gmailu z linkiem.
