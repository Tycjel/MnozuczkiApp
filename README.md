# Mnożuczki 🔥

Aplikacja (PWA) do nauki tabliczki mnożenia – działa na telefonie, także offline.

## Funkcje
- **Seria** 🔥 – liczba poprawnych odpowiedzi z rzędu; pomyłka zeruje serię. Zapisywany jest rekord oraz najdłuższa seria każdego dnia
- **Dzienny cel** – domyślnie 20 zadań (do wyboru 10/20/30/50), z pierścieniem postępu
- **Statystyki**: zadania dziennie i najdłuższa seria dziennie (wykresy z 14 dni), skuteczność, rekord serii, mapa opanowania 10×10, najtrudniejsze działania
- **Tryby**: „Jaki wynik?” (`7 × 8 = ?`), „Czego brakuje?” (`7 × ? = 56` lub `? × 8 = 56`) i Mix
- Wybór liczb: tabliczki (pierwsza liczba 2–10) oraz zakres drugiej liczby (od–do, 1–10)
- Gotowe zestawy: Łatwe, Średnie, Trudne, Pełna tabliczka oraz 🎯 „Moje trudne” (tylko działania, które jeszcze Ci nie wychodzą)
- XP, poziomy, combo, bonus za szybkość, 12 odznak
- Inteligentne losowanie: trudniejsze działania pojawiają się częściej; błędne zadanie wraca na koniec rundy
- Dane zapisują się lokalnie na urządzeniu (`localStorage`)

## Logowanie i synchronizacja (Supabase)
Opcjonalne: logowanie emailem i hasłem oraz zapis postępów w chmurze (ten sam postęp na kilku urządzeniach).
1. W Supabase → SQL Editor uruchom `supabase/schema.sql` (tabela `progress` + zabezpieczenia RLS).
2. Wpisz adres projektu i **publiczny** klucz (anon/publishable) w `config.js`. Nigdy klucza `service_role`/`secret`.
3. Bez uzupełnionego `config.js` aplikacja działa po staremu – bez logowania, dane tylko na telefonie.

Scalanie postępów: dni, działania i XP łączone są „większa wartość wygrywa”, odznaki sumują się, a „Wyzeruj postępy” wygrywa ze starszymi danymi z innych urządzeń.

## Uruchomienie lokalnie
```bash
python3 -m http.server 8000   # i otwórz http://localhost:8000
```

## Na telefonie
Aplikację trzeba wystawić pod adresem HTTPS, np. przez **GitHub Pages**
(Settings → Pages → Deploy from a branch → wybierz gałąź i katalog `/ (root)`).
Potem otwórz adres w przeglądarce telefonu i wybierz „Dodaj do ekranu głównego”.

Po zmianach w plikach podbij `VERSION` w `sw.js`, żeby telefon pobrał nową wersję.
