# Rejestr marek

Jeden plik = jedna marka (albo para marek prowadzonych razem, jak bliźniacze budynki). Agent czyta katalog na starcie każdego zadania. Pliki zaczynające się od `_` nie są markami.

- Nowa marka: skopiuj `_szablon.md` do `<slug>.md` albo poproś agenta: „mamy nowego klienta…”.
- Niewiadome zapisuj jako `[DO UZUPEŁNIENIA]`. Agent nie zgaduje i zgłasza luki.
- Profil nie powtarza skilla marki. Głos i fakty żyją w skillu, profil mówi, gdzie co jest i jak marka jest prowadzona.
- Marka kończy współpracę: `status: archiwum`. Nie kasuj pliku.

Profile z prawdziwymi danymi (ID arkuszy, osoby, adresy) nie trafiają do publicznego repozytorium — wyklucza je `.gitignore`. Pełna paczka z profilami powstaje przez `scripts/pakuj.sh`.
