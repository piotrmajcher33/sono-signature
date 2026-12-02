# Grafika: projekt w Figmie w systemie marki

Cel: gotowe plansze do posta, zrobione w pliku Figma marki, z jej istniejących układów. Agent nie wymyśla nowego stylu. Bierze sprawdzone ramki, podmienia treść i pilnuje, żeby się mieściła.

Marka ma własny proces grafik w skillu (Heima: copy na plansze dla Asi; Nefryt/Topaz: teksty i brief na 03_COPY) → ten plik nie obowiązuje, prowadzi skill marki.

**Zasada nadrzędna (Piotrek, 1.12.2026): tekst na grafice nigdy nie powtarza tekstu posta ani innej planszy.** Żadnego zdania, hasła, liczby ani frazy, która już jest w opisie posta lub na sąsiedniej planszy (także w lekkiej parafrazie, np. „w standardzie” dwa razy). Jeśli plansza nie ma czegoś nowego do powiedzenia — zostaje bez tekstu, a layout jest czystszy (samo zdjęcie, logo, adres). Lepiej mniej tekstu niż powtórka.

## 1. Przygotowanie

1. Profil marki, sekcja „Materiały”: plik Figma, strona z gotowymi postami, format.
2. Teksty na plansze bierz z kolumny „Copy na grafikę” albo napisz je według skilla marki (limity znaków, zakazy). Przed wstawieniem porównaj je słowo po słowie z copy posta na wszystkie kanały i z pozostałymi planszami; każde powtórzenie usuń.
3. Załaduj skill `figma-use` i zrób `create_session` dla pliku.

## 2. Wybór układów

1. Odczytaj stronę z postami: ramki 1080 × 1350 (feed) i 1080 × 1920 (stories).
2. Obejrzyj kilka ramek (zrzut w małej skali) i wybierz układy pasujące do treści: zdjęcie + panel z hasłem, kolorowe tło + zdjęcie, liczba.
3. W karuzeli każda plansza z innego układu albo koloru. Pierwsza plansza mówi, o czym jest post.

## 3. Budowa

1. Nowa sekcja na stronie z postami, pod najniżej położonym elementem, z odstępem. Nazwa: `RRMMDD_marka_temat` (np. `261201_jasmin_metro_przez_ulice`). Nad planszami jedna linia: data · marka · temat · format.
2. Sklonuj wybrane ramki do sekcji (`clone()`), nazwij `01_temat`, `02_temat`…
3. Podmień tylko teksty (hasło, dopisek, etykiety). Logo, telefon, zdjęcia i kolory zostają. Przed zmianą tekstu załaduj jego font. Uwaga: zmiana `characters` zmienia też nazwę warstwy — zapamiętaj nazwę przed zmianą.
4. Zrzut sekcji i kontrola: tekst nie wchodzi na zdjęcie ani poza ramkę, brak sierotek („i”, „w” na końcu linii), polskie znaki się renderują. Poprawka tylko tego, co złe: mniejszy font o kilka punktów albo ręczny podział linii.
5. Nie ruszaj cudzych sekcji i ramek.

## 4. Eksport i Postiz

1. Eksport każdej planszy: `get_screenshot` z `contentsOnly: true`, `maxDimension` = dłuższy bok ramki (1350 albo 1920).
2. Wgraj adresy do Postiza (`uploadFromUrlTool`) od razu, bo adres z Figmy jest krótko ważny.
3. Szkic posta w Postizie według `procesy/publikacja.md`, po kontroli z sekcji 0 (zawsze `draft`; plansze w kolejności).
4. W kalendarzu: link do sekcji w Figmie w kolumnie grafiki, teksty plansz w „Copy na grafikę”, w uwagach ID szkiców z Postiza.

## 4a. Zdjęcia od Piotrka i karuzela seamless

- Zdjęcia wklejone w rozmowie wgrywasz do Figmy przez `upload_assets` z `nodeIds` (prostokąty z wypełnieniem obrazem w układzie). Wymaga dostępu sieci do `mcp.figma.com` (dodane do środowiska 1.12.2026).
- Seamless: jedna szeroka ramka (n × 1080 na 1350) z elementami przechodzącymi przez granice plansz (zdjęcie, koło, pasek). Do eksportu robisz n ramek 1080 × 1350 z przycięciem (`clipsContent`), w każdej klon panoramy przesunięty o −1080 × i. Każdą granicę powinien przecinać co najmniej jeden element.

## 4b. Czcionki marki spoza Google (obejście bez planu Organization)

Agent widzi w Figmie tylko czcionki Google. Teksty w kroju marki (np. Guyot Headline w Ciałozmiennej, PP Radio Grotesk w Heimie) można sklonować, ale nie edytować. Wtedy:

1. W pliku marki są style tekstowe `STORY / …` (oraz kolejne zestawy, np. `POST / …`): nazwa = rola tekstu (H1, H1 kursywa, H2, Lead, Liczba, Tekst, Lista, Podpis). Style w kroju marki stoją na kroju zastępczym z Google (Playfair Display) i mają w opisie „ZAMIEŃ KRÓJ NA: …”. Graficzka zmienia krój raz w stylu — wszystkie teksty przeskakują. Style w krojach Google są od razu finalne.
2. Agent nie przykleja tekstów z 4:5. Ukrywa oryginalne teksty w warstwie „treść”, a nowe układa pod format (większe hasła, łamanie pod 9:16, pasy 250 px u góry i u dołu wolne).
3. Każdy tekst dostaje styl (zakresami, jeśli w jednym tekście jest akcent kursywą) i nazwę warstwy `[styl] początek tekstu`.
4. Pod każdą planszą notatka „STYLE NA TEJ PLANSZY” (tekst → styl), nad sekcją instrukcja jednorazowej podmiany kroju.
5. Eksport do publikacji dopiero po podmianie kroju przez graficzkę (inaczej wyjdzie krój zastępczy).

**Ważne (sprawdzone 2.12.2026):** istniejący styl tekstowy w kroju marki DA SIĘ przypisać nowemu tekstowi (`setTextStyleIdAsync` / `setRangeTextStyleIdAsync`), mimo że agent nie ma kroju: twórz tekst w Inter, wstaw do ramki, ustaw szerokość, a styl przypisz na końcu. Nie da się natomiast zmienić treści istniejącego tekstu w tym kroju ani utworzyć nowego stylu w tym kroju. Dlatego:
- marka ma style w swoim kroju (Heima: NAGŁÓWEK 01, PODTYTUŁ 01, PODSTYTUŁ 02 LIGHT, TEXT 35 REGULAR, TEXT SMALL 25 REGULAR, STOPKA 01…) → używaj ich wprost, bez stylów zastępczych;
- marka nie ma stylów → style zastępcze (punkt 1); po podmianie kroju przez graficzkę używaj ich wprost;
- poprawka treści w istniejącym tekście w kroju marki = nowy tekst z tym samym stylem w miejscu starego (stary ukryj).
- Podgląd agenta pokazuje taki tekst źle (brak kroju, zła wysokość) — oceniaj po danych warstwy (styl, rozmiar), nie po zrzucie; w Figmie graficzki tekst przelicza się sam.

## 5. Oznaczanie AI

Plansze zrobione z gotowych układów i zdjęć marki to nie grafika generowana przez AI — nie zaznaczaj `made_with_ai`. Gdyby obraz był wygenerowany (np. modelem do grafik), zapytaj Piotrka, czy oznaczyć.
