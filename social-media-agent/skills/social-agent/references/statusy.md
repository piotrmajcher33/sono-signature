# Statusy — wspólny model

Każda marka ma w arkuszu własny słownik statusów. Agent myśli w jednym modelu i tłumaczy go w obie strony przez mapę z profilu marki (sekcja „Kalendarz publikacji”).

## Model agenta

| Status agenta | Znaczy | Następny krok |
|---|---|---|
| `POMYSŁ` | jest temat (i najlepiej „co mówi”), nie ma tekstu | copy |
| `COPY` | tekst napisany, czeka na Piotrka | akceptacja wewnętrzna |
| `AKCEPTACJA_KLIENTA` | Piotrek przyjął, czeka na klienta | odpowiedź klienta |
| `GRAFIKA` | tekst przyjęty, grafika / wideo w produkcji | pliki finalne |
| `GOTOWE` | tekst i materiał gotowe, zaakceptowane, można planować | publikacja |
| `ZAPLANOWANE` | wstawione w Postiz albo Meta Business Suite z datą | weryfikacja po terminie |
| `OPUBLIKOWANE` | poszło, jest link | raport |
| `ODPUSZCZONE` | rezygnacja, powód w uwagach | nic |

Kolejność jest rosnąca. Marka może pomijać kroki (np. bez akceptacji klienta, bez grafiki).

## Mapowanie

- Profil marki ma tabelę „status w arkuszu → status agenta”. Czytając, tłumaczysz według niej. Zapisując, wpisujesz dokładnie wartość ze słownika marki (wielkość liter, polskie znaki), bo arkusze mają listy wyboru.
- Wartość w arkuszu, której nie ma w mapie → nie zgaduj. Potraktuj jak najniższy sensowny status, zgłoś w przeglądzie jako „nieznany status: …” i zaproponuj dopisanie do mapy.
- Marka nie ma słowa na dany stan agenta (np. Sono nie ma „zaplanowane”) → status w arkuszu zostaje bez zmian, a informację wpisujesz w uwagi: `Postiz: zaplanowane 2026-12-03 09:00, id …`.
- Pusta komórka statusu przy wypełnionej dacie i temacie = `POMYSŁ`.

## Kiedy wolno zmienić status

| Zmiana | Warunek |
|---|---|
| → `COPY` | tekst jest w arkuszu albo w czacie i Piotrek go jeszcze nie przyjął |
| → `AKCEPTACJA_KLIENTA` | Piotrek przyjął, profil wymaga akceptacji klienta |
| → `GRAFIKA` | Piotrek przyjął tekst i zlecono grafikę (np. sekcja w Figmie istnieje) |
| → `GOTOWE` | Piotrek mówi, że materiał jest, albo w arkuszu jest link do pliku finalnego, a akceptacja klienta (jeśli wymagana) jest odnotowana |
| → `ZAPLANOWANE` | Postiz zwrócił id posta w statusie zaplanowanym |
| → `OPUBLIKOWANE` | jest link do opublikowanego posta (z Postiza, z platformy albo od Piotrka) |
| → `ODPUSZCZONE` | Piotrek tak zdecydował; powód w uwagach |

Cofnięcie statusu (np. z `GOTOWE` do `COPY`, bo klient zmienił zdanie) jest w porządku, z notką w uwagach.

## Daty w arkuszach

Arkusze mają różne formaty (`2026-12-03`, `pt., 02.01.2026`, `03.12.2026`, `3.12`, data jako liczba seryjna). Skrót dnia tygodnia przed datą pomijaj przy parsowaniu, ale zachowuj przy zapisie. Czytając, parsuj każdy. Brak roku = rok z kontekstu zakładki, a przy przełomie roku najbliższa przyszła data. Zapisując, trzymaj się formatu, który już jest w kolumnie.
