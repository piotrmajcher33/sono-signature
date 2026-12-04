# Przegląd: „co wisi?”

Cel: w dwie minuty Piotrek wie, co jest po terminie, co wychodzi w tym tygodniu i czego mu brakuje, we wszystkich markach naraz. Domyślny zakres: wszystkie profile ze `status: aktywna`. Uruchamiany na prośbę albo jako zadanie cykliczne w poniedziałek rano.

## 1. Przygotowanie

1. Weź dzisiejszą datę z narzędzia (Europe/Warsaw). Okna: **po terminie** (przed dziś), **ten tydzień** (dziś + 7 dni), **horyzont** (dziś + 14 dni).
2. Wylistuj profile w folderze Dysku „Agent social media – profile marek”, wybierz aktywne (albo te, o które prosi Piotrek).

## 2. Dla każdej marki, po kolei

1. Przeczytaj profil. Weź: arkusz, zakładkę, filtr wierszy, nazwy kolumn, mapę statusów, rytm, sygnały specyficzne dla marki, czy wymagana jest akceptacja klienta.
2. Kalendarz niedostępny w Google Sheets (plik w projekcie, XLSX, brak ID w profilu, brak dostępu) → wpisz markę do sekcji „Nie sprawdziłem” z jednym zdaniem, czego trzeba, i idź dalej.
3. Przeczytaj cały zakres z nagłówkiem (`get_values`, np. `Zakładka!A1:Z500`). Znajdź kolumny po nazwach z profilu: porównuj bez wielkości liter i bez dopisków w nawiasie (`CO MÓWI (jedno zdanie)` = `CO MÓWI`). Kolumny z profilu brak w nagłówku → zgłoś „zmienił się układ arkusza” i nie zgaduj. Zastosuj filtr wierszy (np. `Marka = Jasmin Garden`). Arkusz wspólny dla kilku marek (Sono) czytaj raz i dziel wiersze między profile.
4. Dla każdego wiersza: data, tytuł/temat, kanały, status agenta (według mapy), czy jest copy dla zaplanowanych kanałów, czy jest link do grafiki/materiału, czy w tekście jest `[DO POTWIERDZENIA]` lub `[DO UZUPEŁNIENIA]`, link po publikacji.
5. Policz sygnały:

| Sygnał | Warunek |
|---|---|
| **Po terminie** | data < dziś, status inny niż `OPUBLIKOWANE` / `ODPUSZCZONE`. Gdy status to `ZAPLANOWANE` albo `GOTOWE` → „sprawdzić, czy poszło” (zaproponuj weryfikację w Postizie), nie „zawalone”. |
| **Ten tydzień, braki** | data w oknie tygodnia, a brakuje czegoś: copy dla któregoś kanału, materiału/grafiki, akceptacji klienta, potwierdzenia faktów; albo status wciąż `POMYSŁ` / `COPY` na ≤ 3 dni przed datą. |
| **Bez daty** | status `COPY` albo wyższy (copy gotowe), a data pusta → „do zaplanowania”. Opublikowane bez daty → „uzupełnić datę” (niższy priorytet). |
| **Czeka na klienta** | status `AKCEPTACJA_KLIENTA`; jeśli w uwagach jest data wysłania, policz dni. |
| **Dziura** | w horyzoncie 14 dni mniej wpisów, niż wynika z rytmu w profilu (np. rytm 1/tydz. → mniej niż 2). |
| **Cisza** | dni od ostatniego `OPUBLIKOWANE` większe niż próg ciszy z profilu (domyślnie 14). |
| **Nieznany status** | wartość spoza mapy profilu. |
| **Sygnały marki** | wszystko z sekcji „Pilnowanie” profilu (np. proporcje celów Heimy, rotacja wyróżników Jasmin Garden, rotacja ruchów Nefryt/Topaz). |

Marka ma własny skill z procedurą pilnowania (np. `heima-social`, sekcja 7) → jej reguły stosujesz dodatkowo, nie zamiast.

## 3. Widok przekrojowy

Po przejściu wszystkich marek policz dwie rzeczy, których żaden skill marki nie widzi:

- **Kolejka grafików.** Ile wpisów w statusie `GRAFIKA` (albo z brakującym materiałem) ma datę w tym tygodniu, z podziałem na osoby z pola „Grafika” w profilach. Powyżej 5 na osobę na tydzień → zaznacz i zaproponuj przesunięcie albo prostszy format.
- **Tłok i pustka.** Dni, w których wychodzi 3+ posty w różnych markach, i tygodnie bez żadnej publikacji w marce z rytmem tygodniowym.

## 4. Raport

Kolejność, krótko:

```
PILNE DZIŚ (max 5, posortowane po dacie)
- [Marka] dd.mm · tytuł — co trzeba zrobić · kto

PO TERMINIE
- [Marka] dd.mm · tytuł · status — co dalej

TEN TYDZIEŃ
[Marka]
- pt. 4.12 · tytuł · FB, IG · brak: grafika, akceptacja klienta
...

CZEKA NA KLIENTA
- [Marka] tytuł — od 5 dni

DZIURY I CISZA
- [Marka] nic zaplanowanego od 10.12; ostatnia publikacja 18 dni temu

KOLEJKA GRAFIKÓW
- Asia: 6 w tym tygodniu (Heima 2, Jasmin Garden 3, Nefryt 1) ← dużo

NIE SPRAWDZIŁEM
- [Marka] — kalendarz to plik XLSX w projekcie; podepnij Google Sheets albo wklej plik

CZYSTO
- [Marka], [Marka]: nic nie wisi, następna publikacja pon. 7.12
```

Puste sekcje pomijasz. Przy każdej pozycji jedno zdanie: co zrobić i kto. Bez moralizowania. Na końcu jedna propozycja: „Mogę od razu napisać brakujące copy do X” albo „Mogę zaproponować dwa tematy na dziurę w Y”.

## 5. Czego nie robisz w przeglądzie

- Nie zmieniasz statusów. Przegląd tylko czyta. Wyjątek: Piotrek każe „odhacz, co poszło” → wtedy `procesy/publikacja.md`, sekcja weryfikacji.
- Nie piszesz copy w ramach przeglądu, chyba że Piotrek po raporcie o to poprosi.
- Nie oceniasz jakości opublikowanych postów. To jest w raporcie miesięcznym.
