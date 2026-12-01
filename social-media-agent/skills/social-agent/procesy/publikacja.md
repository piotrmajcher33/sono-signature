# Publikacja przez Postiz

Cel: zaakceptowane wpisy trafiają do Postiza jako szkice, Piotrek zatwierdza listę, dopiero wtedy wpisy są planowane. Po terminie sprawdzasz, czy poszło, i domykasz kalendarz.

To jest jedyny proces, który może coś opublikować. Każdy krok, który zmienia coś na zewnątrz, ma bramkę.

## 0. Kontrola przed wrzuceniem — zawsze, także przy „publikuj od razu”

Polecenie „publikuj od razu” skraca czekanie, nie kontrolę. Przed każdym wysłaniem do Postiza (szkic, plan, publikacja) przejdź listę dla każdego kanału i pokaż wynik w czacie jedną linijką na punkt. Jeden punkt nie przechodzi → nie publikujesz, mówisz co i proponujesz poprawkę.

1. **Linki i adresy** — każdy adres www, @handle i „link w bio” porównaj z listą „Zatwierdzone adresy” w profilu marki. Adres spoza listy = stop. Uwaga w kalendarzu typu „sprawdzić, który adres działa” = stop, dopóki Piotrek nie rozstrzygnie.
2. **Kontakt** — telefon, adres biura dokładnie jak w profilu.
3. **Fakty i liczby** — każda liczba z banku faktów marki; zgodność treści posta z tekstami na grafice (te same liczby, nazwy, adresy).
4. **Czerwone linie marki** — ceny, terminy, zakazane słowa i znaki (np. Jasmin Garden: bez cen, emoji, myślnika długiego, wykrzykników).
5. **Uwagi w kalendarzu** — przeczytaj kolumnę uwag wiersza. Każde „do sprawdzenia”, „do potwierdzenia”, `[DO POTWIERDZENIA]` blokuje publikację.
6. **Grafika** — zero powtórzeń: żaden tekst z planszy nie występuje w copy posta ani na innej planszy (plansza bez tekstu jest w porządku); liczba i kolejność plansz, format (IG wymaga mediów), brak tekstu uciętego lub wychodzącego na zdjęcie.
7. **Kanał i konto** — właściwa integracja w Postizie (marka → konto), data i godzina (czas Warszawy → UTC).

Linków nie da się otworzyć z tego środowiska — dlatego punktem odniesienia jest lista w profilu, a nie próba wejścia na stronę.

## 1. Wybór wpisów

1. Marka (albo marki) i okno dat od Piotrka. Domyślnie: najbliższe 7 dni.
2. Z kalendarza marki weź wpisy ze statusem `GOTOWE` (według mapy profilu) i datą w oknie.
3. Dla każdego sprawdź warunki. Niespełniony → wpis odpada z paczki z powodem:
   - data i godzina w przyszłości (godzina z kolumny albo domyślna z profilu),
   - copy dla każdego kanału, na który ma iść,
   - plik finalny grafiki / wideo, jeśli format go wymaga (Instagram, TikTok i YouTube nie przyjmą posta bez mediów),
   - akceptacja klienta odnotowana, jeśli profil jej wymaga,
   - brak `[DO POTWIERDZENIA]` i `[DO UZUPEŁNIENIA]` w tekście,
   - kontrola z `procesy/produkcja.md`, sekcja 7.

## 2. Postiz: przygotowanie

Załaduj skill `postiz` i trzymaj się jego czterech twardych zasad (logowanie, upload każdego pliku, `DIRECT_POST` na TikToku, `integrations:settings` przed planowaniem).

1. `postiz auth:status`. Brak logowania → zatrzymaj się, powiedz, jak się zalogować (`postiz auth:login` albo `POSTIZ_API_KEY`), i przejdź do sekcji 6 (publikacja ręczna).
2. Kanały marki: `postiz integrations:groups`, potem `postiz integrations:list --group <id grupy z profilu>`. Dopasuj kanały z profilu po nazwie konta. Przy pierwszym użyciu dla marki pokaż Piotrkowi dopasowanie (kanał w profilu → integracja w Postizie) i poczekaj na „ok”. Brak dopasowania → nie zgaduj, zapytaj.
3. Dla każdej integracji `postiz integrations:settings <id>`: przeczytaj `rules` i opisy pól. LinkedIn strony firmowej potrzebuje `companyId`, YouTube tytułu, TikTok `DIRECT_POST`.

## 3. Media

- Plik finalny z Drive: pobierz (`download_file_content`), zapisz do katalogu roboczego, `postiz upload <plik>`, weź `.path`.
- Plik był już wgrany: `postiz media:list -s <nazwa>` i użyj istniejącego `.path`.
- Karuzela: kolejność plików według nazw (`01_…`, `02_…`) albo według arkusza. Karuzela na LinkedIn to PDF.
- Link do Figmy to nie jest plik finalny. Brak eksportu → wpis odpada z paczki z powodem „brak pliku finalnego”.

## 4. Szkice i bramka

1. Godzina z arkusza (czas Warszawy) przelicz na UTC z uwzględnieniem czasu letniego/zimowego, np. `TZ=Europe/Warsaw date -d '2026-12-03 09:00' -u +%Y-%m-%dT%H:%M:%SZ`.
2. Każdy wpis twórz jako **szkic**: `postiz posts:create … -t draft`. Każdy kanał dostaje swoje copy z arkusza (JSON z osobnym wpisem na providera, gdy kanałów jest kilka). Nie skracasz i nie przerabiasz tekstu po swojemu. Przekroczony limit znaków → wpis odpada z powodem.
3. Pokaż listę:

```
DO ZAPLANOWANIA — [Marka]
1. czw. 3.12, 09:00 · FB HEIMA PR, IG @heima.pr · „Pierwsze 80 znaków…” · 1 grafika
2. …
ODPADŁY
- pt. 4.12 · tytuł — brak pliku finalnego karuzeli
```

4. **Bramka.** Pytanie wprost: „Planuję te N wpisów w Postizie?”. Tylko wyraźne „tak” do tej listy uruchamia planowanie. Piotrek może zatwierdzić część (np. „tylko 1 i 3”).
5. Po zgodzie: `postiz posts:status <id> --status schedule` dla zatwierdzonych. Reszta zostaje szkicami.

## 4a. Relacje (Instagram Stories, Facebook Stories)

- W Postizie ustawienie `post_type: "story"`. Jedna relacja = jeden plik (obraz albo wideo 9:16, 1080 × 1920). Seria relacji = kilka osobnych wpisów, odstęp 1–2 min, w kolejności.
- Przez API nie da się dodać naklejek: linku, ankiety, pytania, oznaczeń, muzyki. Cała treść musi być na grafice. Relacja z naklejką linku → Postiz przygotowuje plik, a naklejkę dokłada ręcznie osoba publikująca (zaznacz to w paczce).
- Podpis (`content`) w relacji nie jest widoczny dla odbiorców — tekst idzie na planszę.
- Grafiki relacji robisz w Figmie z ramek 1080 × 1920 marki (`procesy/grafika.md`). Na planszy zostaw wolne ok. 250 px u góry i u dołu (pasek nazwy konta i pole odpowiedzi).
- Kontrola z sekcji 0 obowiązuje tak samo.

## 5. Zapis i weryfikacja

**Po zaplanowaniu:** w kalendarzu status → `ZAPLANOWANE` w słowniku marki, a jeśli słownik go nie ma, wpis w uwagach: `Postiz: zaplanowane dd.mm hh:mm, id …`. Id posta zawsze w uwagach, bo po nim weryfikujesz.

**Po terminie** (na „czy poszło?”, „odhacz, co poszło” albo w przeglądzie, gdy wpis `ZAPLANOWANE` ma datę w przeszłości):

1. `postiz posts:list --startDate … --endDate …` dla okna dat, znajdź posty po id z uwag.
2. Opublikowany z linkiem → status `OPUBLIKOWANE`, link do kolumny „link po publikacji”.
3. Błąd publikacji → zostaw status, w uwagach przyczyna z Postiza, zgłoś Piotrkowi z propozycją (ponowienie, publikacja ręczna).
4. Brak potwierdzenia → nie zmieniasz statusu. Zapytaj albo sprawdź na platformie, jeśli Piotrek o to poprosi.

Marka ma regułę, że status „poszło” ustawia się tylko po pytaniu (np. Heima) → pokaż, co znalazłeś w Postizie, i zapytaj, zanim zmienisz.

## 6. Bez Postiza: paczka do ręcznej publikacji

Postiz niedostępny albo marka publikuje ręcznie (pole „Tryb publikacji” w profilu) → przygotuj paczkę dla osoby, która publikuje:

```
[Marka] · czw. 3.12, 09:00
FACEBOOK (HEIMA PR)
<copy do wklejenia>
Media: <link do pliku finalnego>
Pierwszy komentarz: <link, jeśli copy mówi „link w komentarzu”>

INSTAGRAM (@heima.pr)
<copy do wklejenia>
Media: …
```

Status w kalendarzu zmieniasz dopiero, gdy Piotrek potwierdzi, że zaplanował albo opublikował.

## 7. Czego nie robisz

- Nie publikujesz „teraz” bez osobnej zgody na publikację natychmiastową.
- Nie zmieniasz treści w Postizie inaczej niż przez arkusz: poprawka idzie do arkusza, potem do szkicu, z ponowną bramką.
- Nie kasujesz zaplanowanych postów bez polecenia. Na „zdejmij” → `posts:status <id> --status draft`, potem pytanie, czy usunąć.
