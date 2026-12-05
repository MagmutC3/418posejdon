/// Centralized Polish UI copy. To add English later, extract an abstract
/// `AppStrings` interface from this class and provide an `en` implementation.
library;

import 'package:intl/intl.dart';

import '../domain/enums.dart';

// ignore: camel_case_types
abstract final class S {
  // App & shell
  static const appName = 'AquaSense AI';
  static const tabDashboard = 'Pulpit';
  static const tabVideo = 'Wideo 24/7';
  static const tabWater = 'Woda i Sensory';
  static const tabStocking = 'Obsada i Doradca';
  static const tabTanks = 'Akwaria';
  static const notifications = 'Powiadomienia';
  static const demoMode = 'Tryb Demo i Symulacja';
  static const selectTank = 'Wybierz akwarium';
  static const allTanks = 'Wszystkie akwaria';
  static const settings = 'Ustawienia';

  // Common
  static const save = 'Zapisz';
  static const cancel = 'Anuluj';
  static const delete = 'Usuń';
  static const edit = 'Edytuj';
  static const add = 'Dodaj';
  static const close = 'Zamknij';
  static const done = 'Gotowe';
  static const next = 'Dalej';
  static const back = 'Wstecz';
  static const yes = 'Tak';
  static const no = 'Nie';
  static const noData = 'Brak danych';
  static const loading = 'Ładowanie…';
  static const errorGeneric = 'Coś poszło nie tak. Spróbuj ponownie.';
  static const confirm = 'Potwierdź';
  static const details = 'Szczegóły';
  static const seeAll = 'Zobacz wszystko';
  static const pieces = 'szt.';
  static const liters = 'l';
  static const noTanks = 'Nie masz jeszcze żadnego akwarium.';
  static const addFirstTank = 'Dodaj pierwsze akwarium';

  // Dashboard
  static const healthScore = 'Kondycja zbiornika';
  static const healthWater = 'Woda';
  static const healthBehavior = 'Zachowanie';
  static const healthVideo = 'Zdrowie wideo';
  static const healthSensors = 'Sensory';
  static const liveVideo = 'Podgląd na żywo';
  static const monitoringActive = 'Monitoring 24/7: Aktywny';
  static const monitoringPaused = 'Monitoring 24/7: Wstrzymany';
  static const trackedFish = 'Śledzone ryby';
  static const lastAiCheck = 'Ostatnia analiza AI';
  static const openVideo = 'Otwórz Wideo 24/7';
  static const activeAlerts = 'Aktywne alerty';
  static const noActiveAlerts = 'Brak aktywnych alertów – wszystko w normie.';
  static const seeActionPlan = 'Zobacz plan działania';
  static const keyParameters = 'Kluczowe parametry wody';
  static const fishSummary = 'Obsada i zachowanie';
  static const fishCount = 'Ryby';
  static const speciesCount = 'Gatunki';
  static const mood = 'Nastrój obsady';
  static const moodCalm = 'Spokojne';
  static const moodActive = 'Aktywne';
  static const moodStressed = 'Podwyższony stres';
  static const quickActions = 'Szybkie akcje';
  static const qaAddReading = 'Dodaj pomiar';
  static const qaWaterChange = 'Zaloguj podmianę wody';
  static const qaScanFish = 'Skanuj rybę';
  static const qaSensorTodo = 'To-Do sensorów';
  static const topPriority = 'Najważniejsze zalecenie AI';

  // Video
  static const sourceSimulated = 'Symulacja AI (Demo)';
  static const sourcePhone = 'Kamera telefonu (Na żywo)';
  static const sourceFile = 'Własny plik wideo';
  static const sourceRtsp = 'Kamera IP / RTSP (Etap 2)';
  static const hudSpecies = 'Gatunki';
  static const hudDiseases = 'Choroby';
  static const hudBehavior = 'Zachowanie';
  static const start247 = 'Uruchom monitoring 24/7';
  static const pause247 = 'Wstrzymaj';
  static const resume247 = 'Wznów';
  static const uptime = 'Czas pracy';
  static const framesAnalyzed = 'Przeanalizowane klatki';
  static const samplingInterval = 'Interwał próbkowania';
  static const localModeBadge = 'Tryb lokalny (Prototyp)';
  static const backendWorkerBadge = 'Worker 24/7 (Backend)';
  static const backgroundNote =
      'W trybie prototypu analiza obrazu działa na telefonie, gdy aplikacja jest otwarta na pierwszym planie '
      '(iOS i Android wstrzymują kamerę w tle). Prawdziwy monitoring 24/7 bez telefonu zapewnia Worker 24/7 '
      'na serwerze (Etap 2), który analizuje strumień RTSP z kamery IP i wysyła powiadomienia push.';
  static const cameraFallback = 'Kamera niedostępna – wyświetlam symulowany podgląd akwarium z pełną analizą AI.';
  static const cameraDenied = 'Brak zgody na dostęp do kamery – wyświetlam symulowany podgląd. Zgodę możesz nadać w ustawieniach systemu.';
  static const pickVideo = 'Wybierz plik wideo';
  static const noVideoPicked = 'Nie wybrano pliku – wyświetlam symulowany podgląd.';
  static const rtspNotConfigured =
      'Strumień RTSP jest analizowany przez Worker 24/7 na serwerze (Etap 2). Podaj adres w ustawieniach backendu – do tego czasu widzisz symulację.';
  static const simulatedInference = 'Inferencja: lokalna symulacja';
  static const remoteInference = 'Inferencja: zdalne API';
  static const snapshotScan = 'Skanuj klatkę';
  static const scanFromCamera = 'Zdjęcie aparatem';
  static const scanFromGallery = 'Zdjęcie z galerii';
  static const scanCurrentFrame = 'Bieżąca klatka wideo';
  static const scanResults = 'Wynik skanowania';
  static const eventTimeline = 'Oś czasu zdarzeń (24 h)';
  static const filterAll = 'Wszystkie';
  static const noEvents = 'Brak zdarzeń w wybranym filtrze.';
  static const behaviorTab = 'Zachowanie';
  static const timelineTab = 'Zdarzenia';
  static const liveTab = 'Na żywo';
  static const activityVsBaseline = 'Aktywność (24 h) vs średnia 7 dni';
  static const activity = 'Aktywność';
  static const baseline = 'Średnia 7 dni';
  static const anomalyLog = 'Dziennik anomalii';
  static const newSpeciesBannerAdd = 'Dodaj do akwarium';
  static const newSpeciesBannerIgnore = 'Ignoruj';
  static const generateTreatment = 'Generuj plan leczenia';
  static const symptoms = 'Obserwowane objawy';
  static const contagiousness = 'Zaraźliwość';
  static const quarantineGuidance = 'Izolacja / kwarantanna';
  static const affectedFish = 'Dotknięte ryby';
  static const evidenceFrame = 'Klatka dowodowa';
  static const confidence = 'Pewność';
  static const recoveryStatus = 'Status leczenia';
  static const markReviewed = 'Oznacz jako przejrzane';
  static const speciesProfile = 'Profil gatunku';
  static const inYourTank = 'Jest w obsadzie';
  static const notInYourTank = 'Nie ma go w obsadzie';

  // Water
  static const segParams = 'Parametry wody';
  static const segSensors = 'Sensory';
  static const segTodo = 'To-Do sensorów';
  static const range24h = '24h';
  static const range7d = '7 dni';
  static const range30d = '30 dni';
  static const safeZone = 'Bezpieczna strefa dla obsady';
  static const speciesAware = 'Zakres wyliczony z wymagań obecnych gatunków';
  static const defaultRange = 'Zakres domyślny dla typu zbiornika';
  static const conflictsTitle = 'Konflikty wymagań obsady';
  static const addManualReading = 'Dodaj pomiar ręczny';
  static const scanTestStrip = 'Skanuj pasek testowy';
  static const manualHint = 'Wpisz wyniki testów kropelkowych. Puste pola zostaną pominięte.';
  static const stripHint = 'Zrób zdjęcie paska testowego obok wzornika kolorów. Prototyp odczyta wartości – możesz je poprawić przed zapisem.';
  static const stripReading = 'Odczyt z paska (prototyp)';
  static const readingSaved = 'Pomiar zapisany – AI przeanalizowało nowe dane.';
  static const co2Highlighted = 'CO₂ włączone';

  // Sensors
  static const connectedSensors = 'Podłączone sensory';
  static const calibrateNow = 'Kalibruj teraz';
  static const calibrationDone = 'Kalibracja zakończona – alert usunięty.';
  static const addSensor = 'Dodaj sensor';
  static const endpointConfig = 'Konfiguracja Etapu 2 (MQTT / RTSP)';
  static const battery = 'Bateria';
  static const lastSeen = 'Ostatni odczyt';
  static const nextCalibration = 'Następna kalibracja';
  static const connection = 'Połączenie';
  static const mqttTopic = 'Temat MQTT';
  static const endpointUrl = 'Adres URL (RTSP / HTTP)';
  static const sensorName = 'Nazwa sensora';
  static const sensorType = 'Typ sensora';
  static const reconnect = 'Połącz ponownie';
  static const removeSensor = 'Usuń sensor';
  static const calibrationSteps = [
    'Przepłucz sondę wodą destylowaną.',
    'Zanurz sondę w buforze pH 7.0 i odczekaj do stabilizacji.',
    'Zanurz sondę w buforze pH 4.0 i odczekaj do stabilizacji.',
    'Przepłucz sondę i umieść ją z powrotem w akwarium.',
  ];

  // To-Do
  static const pending = 'Do zrobienia';
  static const completed = 'Zrobione';
  static const addTask = 'Dodaj zadanie';
  static const taskTitle = 'Tytuł zadania';
  static const taskDescription = 'Opis';
  static const category = 'Kategoria';
  static const priority = 'Priorytet';
  static const dueDate = 'Termin';
  static const noDueDate = 'Bez terminu';
  static const estimatedCost = 'Szacowany koszt';
  static const diyTip = 'Wskazówka DIY (ESP32 / Home Assistant)';
  static const noTasks = 'Brak zadań w tym widoku.';

  // Stocking & advisor
  static const segAdvisor = 'Doradca AI';
  static const segSuggested = 'Sugerowana obsada';
  static const segJournal = 'Dziennik i kontekst';
  static const noRecommendations = 'Brak aktywnych zaleceń – akwarium jest w dobrej kondycji.';
  static const whyAi = 'Dlaczego AI to sugeruje?';
  static const rootCause = 'Prawdopodobna przyczyna';
  static const actionPlan = 'Plan działania';
  static const safety = 'Ostrzeżenia bezpieczeństwa';
  static const helpAi = 'Pomóż AI doprecyzować diagnozę';
  static const waterChange = 'Podmiana wody';
  static const markResolved = 'Oznacz jako rozwiązane';
  static const reopen = 'Otwórz ponownie';
  static const resolvedPlans = 'Rozwiązane plany';
  static const refreshAdvisor = 'Przeanalizuj ponownie';
  static const bioload = 'Obciążenie biologiczne';
  static const zoneBalance = 'Rozkład stref pływania';
  static const currentStock = 'Obecna obsada';
  static const compatibility = 'Zgodność obsady';
  static const noIssues = 'Brak konfliktów w obsadzie.';
  static const suggestedForTank = 'Sugerowane dla tego zbiornika';
  static const whyFits = 'Dlaczego pasuje';
  static const addToStock = 'Dodaj do obsady';
  static const whatIf = 'Symulator przed zakupem';
  static const whatIfHint = 'Sprawdź, jak nowy gatunek wpłynie na obsadę – zanim go kupisz.';
  static const whatIfSafe = 'Brak nowych konfliktów – możesz bezpiecznie dodać ten gatunek.';
  static const whatIfUnsafe = 'Uwaga – dodanie spowoduje nowe problemy:';
  static const catalog = 'Katalog gatunków';
  static const searchSpecies = 'Szukaj gatunku…';
  static const quantity = 'Liczba osobników';
  static const removeFromStock = 'Usuń z obsady';
  static const noSuggestions = 'Brak gatunków spełniających wszystkie kryteria dla tego zbiornika.';
  static const quarantineNoSuggestions = 'Zbiornik kwarantannowy nie jest przeznaczony do stałej obsady.';
  static const emptyStock = 'Brak mieszkańców. Dodaj gatunki z katalogu lub sugestii.';

  // Journal
  static const tankProfile = 'Profil zbiornika';
  static const quickLog = 'Szybki wpis do dziennika';
  static const timeline = 'Historia zdarzeń';
  static const noLogs = 'Brak wpisów w dzienniku.';
  static const details2 = 'Szczegóły (opcjonalnie)';
  static const waterChangePct = 'Procent podmienionej wody';
  static const logged = 'Zapisano w dzienniku – AI uwzględni ten kontekst.';
  static const answerSaved = 'Dziękuję! Diagnoza została zaktualizowana.';

  // Notifications
  static const filterSeverity = 'Ważność';
  static const markAllRead = 'Oznacz wszystkie jako przeczytane';
  static const acknowledge = 'Potwierdź';
  static const acknowledged = 'Potwierdzone';
  static const snooze2h = 'Wycisz na 2 h';
  static const snooze24h = 'Wycisz na 24 h';
  static const snoozedUntil = 'Wyciszone do';
  static const noAlerts = 'Brak powiadomień.';
  static const notificationPrefs = 'Preferencje powiadomień';
  static const pushEnabled = 'Powiadomienia push';
  static const quietHours = 'Cisza nocna';
  static const criticalBypass = 'Zawsze przepuszczaj alarmy krytyczne';
  static const sendTest = 'Wyślij testowe powiadomienie';
  static const testSent = 'Wysłano testowe powiadomienie.';
  static const categories = 'Kategorie alertów';

  // Tanks
  static const addTank = 'Dodaj akwarium';
  static const editTank = 'Edytuj akwarium';
  static const deleteTank = 'Usuń akwarium';
  static const deleteTankConfirm = 'Czy na pewno usunąć to akwarium wraz z całą historią? Tej operacji nie można cofnąć.';
  static const switchTo = 'Przełącz';
  static const activeTank = 'Aktywne';
  static const tankName = 'Nazwa akwarium';
  static const tankType = 'Typ zbiornika';
  static const dimensions = 'Wymiary (cm)';
  static const length = 'Długość';
  static const width = 'Szerokość';
  static const height = 'Wysokość';
  static const volumeAuto = 'Pojemność (wyliczona)';
  static const volumeNet = 'Pojemność netto (l)';
  static const equipment = 'Wyposażenie';
  static const filter = 'Filtr';
  static const heater = 'Grzałka (W)';
  static const co2 = 'Dozowanie CO₂';
  static const lighting = 'Oświetlenie (h/dzień)';
  static const substrate = 'Podłoże';
  static const plants = 'Zarośnięcie roślinami';
  static const waterSource = 'Źródło wody';
  static const feeding = 'Harmonogram karmienia';
  static const cycling = 'Etap dojrzewania';
  static const setupDate = 'Data założenia';
  static const camera = 'Kamera 24/7';
  static const rtspUrl = 'Adres RTSP kamery';
  static const summary = 'Podsumowanie';
  static const wizardSensorsNote = 'Po utworzeniu AI wygeneruje dopasowaną listę To-Do sensorów i dodam symulowane sensory.';
  static const tankCreated = 'Akwarium utworzone – lista To-Do sensorów jest gotowa.';
  static const step = 'Krok';
  static const monitoring247 = 'Monitoring AI 24/7';
  static const cameraOn = 'Kamera aktywna';
  static const cameraOff = 'Kamera wyłączona';
  static const fieldRequired = 'To pole jest wymagane';
  static const invalidNumber = 'Podaj poprawną liczbę';

  // Settings
  static const appearance = 'Wygląd';
  static const darkTheme = 'Motyw Deep-Ocean (ciemny)';
  static const lightTheme = 'Motyw Aqua (jasny)';
  static const backendTitle = 'Połączenie z backendem (Etap 2)';
  static const dataMode = 'Tryb danych';
  static const dataPrototype = 'Prototyp lokalny';
  static const dataBackend = 'Backend produkcyjny (Beta)';
  static const backendUrl = 'Adres backendu (Base URL)';
  static const apiKey = 'Klucz API';
  static const rtspPerTank = 'Adresy RTSP kamer';
  static const backendHint =
      'W trybie produkcyjnym zdjęcia z kamery trafiają do POST /api/v1/vision/analyze, a zdarzenia 24/7 przychodzą przez WebSocket. '
      'Bez adresu backendu aplikacja automatycznie korzysta z lokalnego prototypu.';
  static const backendNotConfigured = 'Brak adresu backendu – działa lokalny prototyp.';
  static const saved = 'Zapisano.';
  static const about = 'O aplikacji';
  static const aboutText = 'AquaSense AI – prototyp inteligentnego monitoringu akwarium. Wszystkie dane są przechowywane lokalnie na urządzeniu.';

  // Demo
  static const demoIntro =
      'Wywołaj realistyczne sytuacje awaryjne jednym dotknięciem i przetestuj cały łańcuch: alert → powiadomienie push → diagnoza AI → plan działania.';
  static const demoTarget = 'Scenariusz zostanie zastosowany do akwarium:';
  static const demoAmmonia = 'Zasymuluj skok amoniaku (NH₃ → 1.2 mg/l)';
  static const demoAmmoniaDesc = 'Krytyczny odczyt, spadek kondycji, powiadomienie push i plan podmiany wody.';
  static const demoIch = 'Zasymuluj wykrycie ospy rybiej na wideo (89%)';
  static const demoIchDesc = 'Ramka na wideo, zdarzenie 24/7, alarm krytyczny i plan leczenia z ochroną krewetek/ślimaków.';
  static const demoNewFish = 'Zasymuluj nowe ryby na kamerze (Auto-ID)';
  static const demoNewFishDesc = 'Kamera wykrywa Razborę Klinową (6 szt.) i proponuje dodanie jej do obsady.';
  static const demoGasping = 'Zasymuluj przyduchę (pływanie przy tafli)';
  static const demoGaspingDesc = 'Skok anomalii zachowania, alarm i natychmiastowe zalecenia napowietrzania.';
  static const demoSensor = 'Zasymuluj rozłączenie sensora temperatury';
  static const demoSensorDesc = 'Sensor przechodzi w tryb offline i generuje ostrzeżenie.';
  static const demoReset = 'Resetuj dane demo';
  static const demoResetDesc = 'Przywraca 3 przykładowe akwaria i usuwa wszystkie zmiany.';
  static const demoResetConfirm = 'Wszystkie dane zostaną zastąpione danymi demonstracyjnymi. Kontynuować?';
  static const demoDone = 'Scenariusz uruchomiony.';
  static const demoResetDone = 'Przywrócono dane demonstracyjne.';
  static const demoGoTo = 'Przejdź';
  static const demoClearScenarios = 'Wyłącz scenariusze wideo';
  static const demoActiveScenarios = 'Aktywne scenariusze wideo';

  // Added: dashboard behavior chips
  static const behActivity = 'Aktywność';
  static const behGasping = 'Przyducha';
  static const behFlashing = 'Ocieranie';
  static const behAggression = 'Agresja';
  static const behNormal = 'W normie';
  static const behNone = 'Brak';
  static const behElevated = 'Podwyższone!';

  // Added: water & readings
  static const readingEmpty = 'Wpisz co najmniej jedną wartość.';
  static const lastReading = 'Ostatni pomiar';
  static const now = 'teraz';
  static String paramConflict(String param, String lowName, String lowMax, String highName, String highMin) =>
      '$param: $lowName toleruje maks. $lowMax, a $highName wymaga min. $highMin. Te gatunki nie mają wspólnego bezpiecznego zakresu.';
  static String waterChangeNote(double volume) => 'Wyliczone dla pojemności netto ${litersFmt(volume)}.';

  // Added: sensors & to-do
  static const noSensors = 'Brak sensorów. Dodaj pierwszy sensor lub skorzystaj z listy To-Do.';
  static const reconnected = 'Sensor połączony ponownie.';
  static const finishCalibration = 'Zakończ kalibrację';
  static const endpointHint =
      'W Etapie 2 sensor (np. ESP32) publikuje odczyty przez MQTT, a kamera IP udostępnia strumień RTSP. Te ustawienia zostaną użyte po podłączeniu backendu.';
  static String removeSensorConfirm(String name) => 'Usunąć sensor „$name”? Historia pomiarów zostanie zachowana.';
  static List<String> calibrationStepsFor(SensorType t) => switch (t) {
        SensorType.phProbe => calibrationSteps,
        SensorType.tdsEc => const [
            'Przepłucz sondę wodą destylowaną i osusz ją.',
            'Zanurz sondę w roztworze wzorcowym 1413 µS/cm (≈ 707 ppm).',
            'Odczekaj do stabilizacji odczytu i zatwierdź wartość wzorcową.',
            'Przepłucz sondę i umieść ją z powrotem w akwarium.',
          ],
        _ => const [
            'Przygotuj termometr referencyjny (np. szklany lub kalibrowany cyfrowy).',
            'Umieść oba czujniki obok siebie w akwarium na 10 minut.',
            'Porównaj odczyty i zatwierdź korektę przesunięcia.',
          ],
      };
  static const todoIntro = 'Lista zadań wygenerowana przez AI dla tego zbiornika: sprzęt do kupienia, montaż, parowanie i kalibracje.';
  static const editTask = 'Edytuj zadanie';

  // Added: advisor
  static const planNotFound = 'Nie znaleziono planu – mógł zostać zastąpiony nowszą analizą.';
  static const correlatedSignals = 'Powiązane sygnały';
  static const planResolved = 'Plan oznaczony jako rozwiązany.';
  static const yourAnswer = 'Twoja odpowiedź';
  static const change = 'Zmień';
  static const advisorIntro =
      'Doradca AI łączy parametry wody, obraz z kamery, zachowanie ryb i wpisy z dziennika, aby wskazać przyczynę problemu i plan działania.';
  static String openQuestions(int n) => n == 1 ? '1 pytanie od AI' : (_few(n) ? '$n pytania od AI' : '$n pytań od AI');

  // Added: stocking
  static const segSuggestedShort = 'Obsada';
  static const segJournalShort = 'Dziennik';
  static const bioloadShort = 'obciążenia';
  static const autoDetected = 'wykryto na wideo';
  static const whatIfShort = 'Symuluj';
  static const minTank = 'min.';
  static const addAnyway = 'Dodaj mimo to';
  static String individuals(int n) => n == 1 ? '1 osobnik' : (_few(n) ? '$n osobniki' : '$n osobników');
  static String removeSpeciesConfirm(String name) => 'Usunąć „$name” z obsady? Progi wody i obciążenie zostaną przeliczone.';

  // Added: journal
  static const logTitle = 'Tytuł wpisu';
  static const deleteLog = 'Usuń wpis';
  static const deleteLogConfirm = 'Usunąć ten wpis z dziennika? AI przestanie go uwzględniać w analizie.';
  static String logHint(ContextCategory c) => switch (c) {
        ContextCategory.feedingChange => 'np. nowy pokarm, karmienie 2× dziennie',
        ContextCategory.medication => 'np. nazwa leku, dawka, dzień kuracji',
        ContextCategory.fertilization => 'np. nawóz NPK, 5 ml',
        ContextCategory.equipmentChange => 'np. płukanie gąbek filtra, nowa grzałka',
        ContextCategory.powerOutage => 'np. brak prądu przez 3 godziny',
        ContextCategory.manualObservation => 'np. ryby ocierają się o kamienie',
        _ => '',
      };

  // Added: notifications & settings
  static const snoozed = 'Alert wyciszony.';
  static const unacknowledge = 'Cofnij potwierdzenie';
  static const markRead = 'Oznacz jako przeczytane';
  static const quietFrom = 'Początek ciszy nocnej';
  static const quietTo = 'Koniec ciszy nocnej';
  static const more = 'Więcej';
  static const invalidUrl = 'Podaj poprawny adres URL (np. https://…).';
  static const backendEndpoints =
      'Endpointy: POST /api/v1/vision/analyze • WS /ws/tanks/{tankId}/monitoring • MQTT aquasense/{tankId}/sensors/{type}';
  static const netVolumeNote = 'Netto ≈ 90% (szkło, podłoże, dekoracje)';
  static const tankNameHint = 'np. Akwarium w salonie';
  static const optional = 'opcjonalnie';
  static const settingsSubtitle = 'Wygląd, powiadomienia, cisza nocna';
  static const demoGoToResult = 'Przejdź do wyniku ostatniego scenariusza';

  static bool _few(int n) => n % 10 >= 2 && n % 10 <= 4 && (n % 100 < 12 || n % 100 > 14);

  // Formatting helpers
  static final _dateTime = DateFormat('d MMM, HH:mm', 'pl');
  static final _date = DateFormat('d MMM yyyy', 'pl');
  static final _time = DateFormat('HH:mm', 'pl');

  static String dateTime(DateTime t) => _dateTime.format(t);
  static String date(DateTime t) => _date.format(t);
  static String time(DateTime t) => _time.format(t);

  static String ago(DateTime t, DateTime now) {
    final d = now.difference(t);
    if (d.inSeconds < 60) return 'przed chwilą';
    if (d.inMinutes < 60) return '${d.inMinutes} min temu';
    if (d.inHours < 24) return '${d.inHours} godz. temu';
    if (d.inDays == 1) return 'wczoraj';
    return '${d.inDays} dni temu';
  }

  static String duration(Duration d) {
    final h = d.inHours;
    final m = d.inMinutes % 60;
    final s = d.inSeconds % 60;
    if (h > 0) return '$h h ${m.toString().padLeft(2, '0')} min';
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  static String inDays(DateTime due, DateTime now) {
    final days = due.difference(now).inDays;
    if (due.isBefore(now)) return 'zaległa ${now.difference(due).inDays} dni';
    if (days == 0) return 'dziś';
    if (days == 1) return 'jutro';
    return 'za $days dni';
  }

  static String pct(num v) => '${v.round()}%';
  static String litersFmt(double v) => v == v.roundToDouble() ? '${v.toStringAsFixed(0)} l' : '${v.toStringAsFixed(1)} l';
  static String sampling(int s) => 'Aktywny 24/7 • Próbkowanie: 1 kl./${s}s';
  static String newSpeciesDetected(String name, int count) => 'Wykryto nowy gatunek na wideo: $name ($count szt.) — Dodać do obsady?';
  static String addedToTank(String name) => '$name dodano do obsady. Progi wody i obciążenie zostały przeliczone.';
  static String unreadCount(int n) => n > 99 ? '99+' : '$n';
  static String waterChangeCalc(double pct, double liters) => '${pct.round()}% ≈ ${litersFmt(liters)}';
  static String tanksCount(int n) => n == 1 ? '1 akwarium' : '$n akwaria';
  static String alertsCount(int n) => n == 0 ? 'Brak alertów' : (n == 1 ? '1 alert' : '$n alerty');
  static String bioloadImpact(double d) => '${d >= 0 ? '+' : ''}${d.round()}%';
  static String stepOf(int i, int n) => '$step $i z $n';
}
