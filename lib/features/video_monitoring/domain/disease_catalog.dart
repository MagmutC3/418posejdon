import '../../../core/domain/enums.dart';

/// Clinical profile of a fish disease shown in the disease detail sheet and
/// used by the advisor to build treatment plans. All copy in Polish.
class DiseaseProfile {
  const DiseaseProfile({
    required this.flag,
    required this.namePl,
    required this.symptomsPl,
    required this.contagiousnessLevel,
    required this.contagiousnessPl,
    required this.quarantinePl,
    required this.treatmentStepsPl,
    required this.usesCopperOrMalachite,
    required this.likelyCausesPl,
  });

  final DiseaseFlag flag;
  final String namePl;
  final List<String> symptomsPl;

  /// 1 = low, 2 = medium, 3 = high.
  final int contagiousnessLevel;
  final String contagiousnessPl;
  final String quarantinePl;
  final List<String> treatmentStepsPl;

  /// Whether standard medication contains copper / malachite green (toxic to invertebrates).
  final bool usesCopperOrMalachite;
  final String likelyCausesPl;
}

const Map<DiseaseFlag, DiseaseProfile> kDiseaseCatalog = {
  DiseaseFlag.ich: DiseaseProfile(
    flag: DiseaseFlag.ich,
    namePl: 'Ospa rybia (Ich)',
    symptomsPl: [
      'Białe kropki wielkości ziarenka soli na ciele i płetwach',
      'Ocieranie się o podłoże i dekoracje',
      'Sklejone płetwy, przyspieszony oddech',
    ],
    contagiousnessLevel: 3,
    contagiousnessPl: 'Wysoka – pasożyt Ichthyophthirius multifiliis rozprzestrzenia się na całą obsadę',
    quarantinePl: 'Leczy się cały zbiornik (pasożyt jest w wodzie). Najbardziej osłabione ryby można przenieść do zbiornika szpitalnego.',
    treatmentStepsPl: [
      'Codziennie odmulaj dno i podmieniaj 25% wody – usuwasz cysty pasożyta',
      'Kontynuuj leczenie 3 dni po zniknięciu ostatniej białej kropki',
    ],
    usesCopperOrMalachite: true,
    likelyCausesPl: 'Nowe ryby bez kwarantanny, nagły spadek temperatury, stres.',
  ),
  DiseaseFlag.finRot: DiseaseProfile(
    flag: DiseaseFlag.finRot,
    namePl: 'Martwica płetw',
    symptomsPl: ['Postrzępione, skracające się płetwy', 'Biały lub czerwony brzeg płetw', 'Apatia'],
    contagiousnessLevel: 2,
    contagiousnessPl: 'Średnia – infekcja bakteryjna, szerzy się przy złej jakości wody',
    quarantinePl: 'Przenieś chore ryby do zbiornika szpitalnego, by leczyć je antybiotykiem bez szkody dla filtra.',
    treatmentStepsPl: [
      'Popraw jakość wody: podmiana 30% i sprawdzenie NH₃/NO₂⁻',
      'Zastosuj preparat antybakteryjny w zbiorniku szpitalnym zgodnie z ulotką',
      'Sprawdź, czy żadna ryba nie podgryza płetw',
    ],
    usesCopperOrMalachite: false,
    likelyCausesPl: 'Zła jakość wody, podgryzanie płetw, stres.',
  ),
  DiseaseFlag.fungus: DiseaseProfile(
    flag: DiseaseFlag.fungus,
    namePl: 'Pleśniawka',
    symptomsPl: ['Białe, watowate naloty na ciele lub pyszczku', 'Ryba ociera się, traci apetyt'],
    contagiousnessLevel: 1,
    contagiousnessPl: 'Niska – zakażenie wtórne osłabionych ryb',
    quarantinePl: 'Zalecana izolacja w zbiorniku szpitalnym.',
    treatmentStepsPl: [
      'Zastosuj preparat przeciwgrzybiczy w zbiorniku szpitalnym',
      'Usuń martwe ryby i resztki pokarmu z dna',
      'Podmień 25% wody i odmul dno',
    ],
    usesCopperOrMalachite: true,
    likelyCausesPl: 'Uszkodzenia skóry, niska temperatura, zła jakość wody.',
  ),
  DiseaseFlag.dropsy: DiseaseProfile(
    flag: DiseaseFlag.dropsy,
    namePl: 'Puchlina wodna',
    symptomsPl: ['Rozdęty brzuch', 'Nastroszone łuski („szyszka”)', 'Wytrzeszcz oczu'],
    contagiousnessLevel: 1,
    contagiousnessPl: 'Niska – objaw ciężkiej infekcji narządów wewnętrznych',
    quarantinePl: 'Natychmiast odizoluj chorą rybę – rokowanie jest niepewne.',
    treatmentStepsPl: [
      'Kąpiel w soli Epsom (1 łyżeczka na 20 l) w zbiorniku szpitalnym',
      'Antybiotyk o szerokim spektrum zgodnie z zaleceniem weterynarza',
      'Zbadaj parametry wody w głównym zbiorniku',
    ],
    usesCopperOrMalachite: false,
    likelyCausesPl: 'Długotrwały stres, zła jakość wody, infekcja bakteryjna.',
  ),
  DiseaseFlag.velvet: DiseaseProfile(
    flag: DiseaseFlag.velvet,
    namePl: 'Choroba aksamitna (Oodinoza)',
    symptomsPl: ['Złotawy, pyłkowy nalot (widoczny pod latarką)', 'Szybki oddech', 'Sklejone płetwy'],
    contagiousnessLevel: 3,
    contagiousnessPl: 'Bardzo wysoka – pasożyt Oodinium',
    quarantinePl: 'Leczy się cały zbiornik. Zaciemnij akwarium na czas leczenia.',
    treatmentStepsPl: [
      'Zaciemnij zbiornik (pasożyt potrzebuje światła)',
      'Zastosuj preparat przeciw oodinozie zgodnie z ulotką',
      'Zwiększ napowietrzanie',
    ],
    usesCopperOrMalachite: true,
    likelyCausesPl: 'Zawleczenie z nowymi rybami, stres.',
  ),
  DiseaseFlag.cloudyEye: DiseaseProfile(
    flag: DiseaseFlag.cloudyEye,
    namePl: 'Zmętnienie oczu',
    symptomsPl: ['Mleczne, zmętniałe oko', 'Ryba gorzej widzi pokarm'],
    contagiousnessLevel: 1,
    contagiousnessPl: 'Niska – najczęściej skutek złej jakości wody',
    quarantinePl: 'Izolacja zwykle niepotrzebna.',
    treatmentStepsPl: ['Seria podmian 25% przez 3 dni', 'Sprawdź pH i NH₃', 'Wzbogać dietę o witaminy'],
    usesCopperOrMalachite: false,
    likelyCausesPl: 'Zła jakość wody, urazy mechaniczne.',
  ),
  DiseaseFlag.clampedFins: DiseaseProfile(
    flag: DiseaseFlag.clampedFins,
    namePl: 'Sklejone płetwy',
    symptomsPl: ['Płetwy złożone przy ciele', 'Kołysanie się w miejscu', 'Apatia'],
    contagiousnessLevel: 1,
    contagiousnessPl: 'Niska – objaw stresu lub wczesna faza choroby',
    quarantinePl: 'Obserwuj rybę – izolacja przy pojawieniu się innych objawów.',
    treatmentStepsPl: ['Sprawdź wszystkie parametry wody', 'Podmień 20–30% wody', 'Obserwuj przez 48 h pod kątem innych objawów'],
    usesCopperOrMalachite: false,
    likelyCausesPl: 'Stres, zła jakość wody, początki infekcji pasożytniczej.',
  ),
};
