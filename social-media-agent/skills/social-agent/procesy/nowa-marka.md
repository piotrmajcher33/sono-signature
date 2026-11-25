# Nowa marka albo zmiana w profilu

Cel: nowy klient lub marka ma profil, kalendarz i (jeśli trzeba) własny skill głosu, zanim powstanie pierwszy post. Ten sam proces na zmiany: nowa osoba po stronie klienta, nowy arkusz, nowy kanał, wstrzymanie marki.

## 1. Zbierz minimum

Najpierw weź, co się da, bez pytania: materiały, które Piotrek wkleił, Drive (foldery klienta), strona www marki, istniejące profile w mediach (jeśli są publiczne i dostępne), wcześniejsze maile o kliencie. Potem jedna wiadomość z pytaniami tylko o to, czego nie znalazłeś:

1. Marka i klient (czy to marka klienta, inwestycja, kampania, profil własny Heimy).
2. Kanały i konta (nazwa strony, handle).
3. Gdzie jest kalendarz publikacji (link do arkusza) albo czy mamy go założyć.
4. Rytm (ile wpisów tygodniowo / miesięcznie) i z kim w Heimie: kto prowadzi, kto robi grafiki.
5. Akceptacja po stronie klienta: kto, jakim kanałem, ile czasu potrzebuje.
6. Źródło faktów (prezentacja, strona, brief) i czerwone linie (czego nie mówimy: ceny, terminy, nazwy produktów, tematy wrażliwe).
7. Publikacja: przez Postiz (która grupa/klient) czy ręcznie.
8. Raport: czy i co klient chce dostawać.

## 2. Profil

Skopiuj `marki/_szablon.md` do `marki/<slug>.md` (slug: małe litery, myślniki, bez polskich znaków). Wypełnij tym, co wiesz. Każda niewiadoma: `[DO UZUPEŁNIENIA]`. Nie zgadujesz ID arkuszy, adresów, osób.

Mapa statusów: przeczytaj listę wyboru w kolumnie statusu arkusza (albo zakładkę z listami) i przypisz każdą wartość do statusu agenta według `references/statusy.md`.

## 3. Kalendarz

- Klient ma swój arkusz → wpisz do profilu ID, zakładkę, nazwy kolumn z nagłówka, filtr (jeśli w arkuszu jest kilka marek).
- Kalendarza nie ma → zaproponuj nowy arkusz w standardzie agenta i załóż go dopiero po zgodzie. Kolumny standardowe:

`DATA · GODZ. · TYTUŁ · CEL · CO MÓWI · FORMAT · KANAŁY · KTO · COPY FB · COPY IG · COPY LINKEDIN · COPY TIKTOK · COPY NA GRAFIKĘ · GRAFIKA (LINK) · STATUS · AKCEPTACJA KLIENTA · LINK PO PUBLIKACJI · UWAGI`

Statusy: `pomysł · copy · u klienta · grafika · gotowe · zaplanowane · poszło · odpuszczone`. Kolumny kanałów, których marka nie ma, pomiń.

## 4. Postiz

Jeśli marka publikuje przez Postiz: `postiz integrations:groups` i `integrations:list`. Brak grupy klienta albo kanałów → powiedz Piotrkowi, co trzeba podpiąć w panelu Postiza (kanały łączy się tam przez logowanie do platformy, agent tego nie zrobi). Do profilu wpisz nazwę grupy i nazwy kont, nie ID.

## 5. Skill głosu

Marka, dla której będziemy pisać regularnie, potrzebuje własnego skilla głosu, jak Heima, Jasmin Garden czy NFP. Zaproponuj go, gdy masz materiał: 5–10 opublikowanych postów (albo postów, które Piotrek uważa za wzorcowe) i bank faktów.

Budujesz go skillem `skill-creator`, w układzie sprawdzonym w istniejących skillach marek:

1. Bank faktów (z czego wolno brać liczby; czego nie podajemy).
2. Wyróżniki / cele / filary (o czym mówi pojedynczy post; rotacja).
3. Głos (jak brzmi, z cytatami z prawdziwych postów).
4. Zakazy (AI slop i zakazy specyficzne dla marki).
5. Zasady per kanał.
6. Copy na grafiki (pola, limity znaków).
7. Format oddania i zapis do kalendarza.
8. Kontrola przed oddaniem.

Po powstaniu skilla wpisz jego nazwę w `skill_glosu` profilu. Do tego czasu marka korzysta z sekcji „Głos i fakty” profilu.

## 6. Zapis profilu

- Claude Code z lokalną kopią wtyczki: zapisz plik w `marki/` i powiedz, że trzeba przebudować paczkę (`scripts/pakuj.sh`), żeby trafił do Cowork / claude.ai.
- Cowork / claude.ai (pliki wtyczki tylko do odczytu): oddaj gotowy plik profilu przez udostępnienie pliku i napisz jednym zdaniem, jak go dołożyć (podmiana w katalogu `marki/` i ponowne spakowanie, albo poproś o to sesję Claude Code z repozytorium).

Na koniec pokaż w czacie: co jest w profilu, listę `[DO UZUPEŁNIENIA]` i pierwszy krok (zwykle: plan pierwszego miesiąca).

## 7. Wstrzymanie i archiwum

Klient kończy współpracę albo pauzuje → `status: wstrzymana` albo `archiwum` w profilu (marka znika z przeglądów). Nie kasujesz profilu ani wierszy w arkuszu.
