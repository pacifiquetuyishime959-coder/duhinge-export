class DuhingeCropGuide {
  final String id;
  final String icon;
  final String nameFr;
  final String nameRn;
  final String focusFr;
  final String focusRn;
  final List<String> tipsFr;
  final List<String> tipsRn;

  const DuhingeCropGuide({
    required this.id,
    required this.icon,
    required this.nameFr,
    required this.nameRn,
    required this.focusFr,
    required this.focusRn,
    required this.tipsFr,
    required this.tipsRn,
  });
}

class DuhingeSupplier {
  final String name;
  final String productFr;
  final String productRn;
  final String location;
  final String status;

  const DuhingeSupplier({
    required this.name,
    required this.productFr,
    required this.productRn,
    required this.location,
    required this.status,
  });
}

class DuhingeMarketInfo {
  final String cropFr;
  final String cropRn;
  final String infoFr;
  final String infoRn;
  final String source;

  const DuhingeMarketInfo({
    required this.cropFr,
    required this.cropRn,
    required this.infoFr,
    required this.infoRn,
    required this.source,
  });
}

const List<DuhingeCropGuide> duhingeCropGuides = [
  DuhingeCropGuide(
    id: 'cafe',
    icon: '☕',
    nameFr: 'Café (Ikawa)',
    nameRn: 'Ikawa',
    focusFr: 'Filière prioritaire · Qualité & renouvellement',
    focusRn: 'Igiterwa nyamukuru · Akanovera n’ugusubiriza',
    tipsFr: [
      'Renouveler progressivement les caféiers vieillissants avec des plants de pépinière certifiés.',
      'Pratiquer le paillage et la taille régulière pour améliorer le rendement.',
      'Récolter uniquement les cerises bien mûres (rouges) pour garantir une meilleure qualité.',
      'Surveiller les feuilles et contacter un agronome en cas de taches ou de jaunissement.',
    ],
    tipsRn: [
      'Subiriza buhorobuhoro ibiti vy’ikawa bishaje ukoresheje ingemwe zizewe.',
      'Sasa ivyatsi kandi ucagure ibiti kugira umwimbu wiyongere.',
      'Soroma ikawa zihiye neza gusa kugira zigire akanovera keza.',
      'Raba ibibabi kandi ubaze umuhinga ubonye indwara.',
    ],
  ),
  DuhingeCropGuide(
    id: 'the',
    icon: '🍵',
    nameFr: 'Thé (Icayi)',
    nameRn: 'Icayi',
    focusFr: 'Entretien des parcelles & récolte sélective',
    focusRn: 'Kubungabunga imirima n’ugusoroma neza',
    tipsFr: [
      'Maintenir une bonne couverture du sol pour limiter l’érosion sur les pentes.',
      'Appliquer la fertilisation selon les recommandations techniques de la filière.',
      'Cueillir les jeunes pousses tendres pour préserver la qualité à la livraison.',
      'Transporter rapidement les feuilles récoltées vers le point de collecte.',
    ],
    tipsRn: [
      'Kingira isi ku misozi kugira inkukura ntizitware ifumbire.',
      'Shiramwo ifumbire uko abahinga babisaba.',
      'Soroma amababi mato mato kugira icayi kigire agaciro.',
      'Twara vuba amababi yisoromwe aho bakusanyiriza.',
    ],
  ),
  DuhingeCropGuide(
    id: 'coton',
    icon: '🌾',
    nameFr: 'Coton (Ipamba)',
    nameRn: 'Ipamba',
    focusFr: 'Gestion de l’eau, semis & tri qualité',
    focusRn: 'Gufata neza amazi, gutera n’ugutandukanya',
    tipsFr: [
      'Préparer le champ tôt et choisir des semences adaptées et saines.',
      'Respecter l’espacement recommandé et désherber régulièrement.',
      'Surveiller les ravageurs dès l’apparition des premiers boutons floraux.',
      'Stocker le coton récolté au sec et séparer les différentes qualités.',
    ],
    tipsRn: [
      'Tegura umurima kare kandi uhitemwo imbuto nziza.',
      'Tera ku mirongo hagenwe kandi ubagare kenshi.',
      'Raba udukoko hakiri kare mu gihe ibiterwa bitanguye gushurika.',
      'Bika ipamba ahantu humye kandi uritandukanye ukurikije ubwiza.',
    ],
  ),
];

const List<DuhingeSupplier> duhingeSuppliers = [
  DuhingeSupplier(
    name: 'Pépinière Modèle Gitega (Démo)',
    productFr: 'Plants de caféiers sélectionnés',
    productRn: 'Ingemwe z’ikawa zirobanuye',
    location: 'Gitega',
    status: 'Vérifié (Démo)',
  ),
  DuhingeSupplier(
    name: 'Coopérative Intrants Kayanza (Démo)',
    productFr: 'Outils agricoles & équipements de taille',
    productRn: 'Ibikoresho vyo kurima n’ivyo gucagura',
    location: 'Kayanza',
    status: 'Vérifié (Démo)',
  ),
  DuhingeSupplier(
    name: 'Centre Semences Imbo (Démo)',
    productFr: 'Semences de coton & conseils techniques',
    productRn: 'Imbuto z’ipamba n’impanuro z’ubuhinga',
    location: 'Bubanza',
    status: 'Vérifié (Démo)',
  ),
];

const List<DuhingeMarketInfo> duhingeMarkets = [
  DuhingeMarketInfo(
    cropFr: 'Café (Cerises / Parche)',
    cropRn: 'Ikawa',
    infoFr: 'Se référer aux tarifs et calendriers officiels publiés par la filière pour la campagne en cours.',
    infoRn: 'Raba ibiciro vyemewe bitangazwa n’abajejwe ikawa mu gihe c’umwimbu.',
    source: 'Source officielle filière (à actualiser)',
  ),
  DuhingeMarketInfo(
    cropFr: 'Thé (Feuilles vertes)',
    cropRn: 'Icayi',
    infoFr: 'Livraison via les points de collecte agréés. Conserver un bon de pesée pour le suivi des paiements.',
    infoRn: 'Gushikana icayi aho cegeranyirizwa no kubika igipapuro c’ibiro vyapimwe.',
    source: 'Coopérative partenaire (Démo)',
  ),
  DuhingeMarketInfo(
    cropFr: 'Coton (Graine)',
    cropRn: 'Ipamba',
    infoFr: 'Le classement qualité (1er / 2e choix) influence la valeur du lot. Garder le coton propre et sec.',
    infoRn: 'Ubwiza bw’ipamba ni bwo butuma rigura neza. Ribike ahantu hasukuye kandi humye.',
    source: 'Point de collecte (Démo)',
  ),
];
