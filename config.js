// Konfiguracja chmury (Supabase). Tu wpisujemy adres projektu i klucz PUBLICZNY (anon / publishable).
// Nigdy nie wpisuj tu klucza "service_role" ani "secret"!
// Gdy pola są puste, aplikacja działa bez logowania (postępy tylko na telefonie).
window.MNOZUCZKI_CONFIG = {
  supabaseUrl: 'https://vrietciqmjwfwwycfgeq.supabase.co',
  supabaseKey: 'sb_publishable_UqwW-NCJmGlCXEjVW0Y97Q_FhRzsjN2',
  // Dokąd prowadzi link z maila potwierdzającego (musi być też w Supabase → Authentication → URL Configuration)
  redirectUrl: 'https://tycjel.github.io/MnozuczkiApp/'
};
