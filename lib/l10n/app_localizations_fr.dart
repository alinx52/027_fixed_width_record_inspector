// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Inspecteur d’enregistrements à largeur fixe';

  @override
  String get appDescription =>
      'Prévisualisez les champs et trouvez les lignes non conformes à une disposition fixe, entièrement hors ligne.';

  @override
  String get languageTooltip => 'Choisir la langue';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get appearanceTooltip => 'Choisir l’apparence';

  @override
  String get appearanceMaterial => 'Matériel';

  @override
  String get appearanceFlat => 'Plate';

  @override
  String get appearanceSoft => 'Douce';

  @override
  String get recordTextLabel => 'Texte des enregistrements';

  @override
  String get recordTextHint => 'Collez ou saisissez des lignes à largeur fixe';

  @override
  String get fieldWidthsLabel => 'Largeurs des champs';

  @override
  String get fieldWidthsHint => 'Par exemple : 3,5,4';

  @override
  String get inspectRecords => 'Inspecter les enregistrements';

  @override
  String get clearInput => 'Effacer la saisie';

  @override
  String get inspectionResult => 'Résultat de l’inspection';

  @override
  String rows(int count) {
    return 'Lignes : $count';
  }

  @override
  String expectedLength(int count) {
    return 'Longueur attendue : $count';
  }

  @override
  String matchingRows(int count) {
    return 'Lignes conformes : $count';
  }

  @override
  String get allRowsMatch => 'Toutes les lignes sont conformes';

  @override
  String get needsReview => 'À vérifier';

  @override
  String get fieldPreview => 'Aperçu de la première ligne';

  @override
  String fieldValue(int index, String value) {
    return 'Champ $index : $value';
  }

  @override
  String get emptyValue => '(vide)';

  @override
  String overflowValue(String value) {
    return 'Dépassement : $value';
  }

  @override
  String mismatchRow(int row, int actual, String status) {
    return 'Ligne $row · longueur $actual · $status';
  }

  @override
  String shortBy(int count) {
    return 'Il manque $count';
  }

  @override
  String longBy(int count) {
    return 'Dépasse de $count';
  }

  @override
  String moreMismatches(int count) {
    return '$count autres lignes non conformes';
  }

  @override
  String get recordRequired => 'Saisissez le texte des enregistrements.';

  @override
  String get widthsRequired => 'Saisissez les largeurs des champs.';

  @override
  String get widthsMalformed =>
      'Utilisez des entiers positifs séparés par des virgules.';

  @override
  String get widthCountInvalid => 'Saisissez entre 1 et 50 largeurs de champ.';

  @override
  String get widthOutOfRange =>
      'Chaque largeur doit être comprise entre 1 et 1000.';

  @override
  String get widthTotalTooLarge =>
      'La largeur totale ne peut pas dépasser 10000.';

  @override
  String get tooManyRows => 'Le texte ne peut pas dépasser 1000 lignes.';

  @override
  String get textTooLarge => 'Le texte ne peut pas dépasser 100000 caractères.';

  @override
  String get helpTooltip => 'Aide et guide';

  @override
  String get helpTitle =>
      'Guide de l\'inspecteur d\'enregistrements à largeur fixe';

  @override
  String get helpProblemSolvedTitle => 'Problème résolu';

  @override
  String get helpProblemSolvedContent =>
      'Compare des enregistrements texte à largeur fixe (par exemple des exports bancaires, EDI ou de systèmes hérités) à une liste de largeurs de champ : compte les lignes dont la longueur correspond à la largeur totale et montre comment la première ligne est découpée en champs.';

  @override
  String get helpHowToUseTitle => 'Mode d\'emploi';

  @override
  String get helpHowToUseContent =>
      'Collez ou saisissez les lignes dans Texte des enregistrements, un enregistrement par ligne. Saisissez les Largeurs des champs sous forme d’entiers séparés par des virgules (par exemple 3,5,4), puis appuyez sur Inspecter les enregistrements. Effacer la saisie vide les deux champs et supprime le résultat.';

  @override
  String get helpReadingResultsTitle => 'Lecture des résultats';

  @override
  String get helpReadingResultsContent =>
      'Le résultat indique Lignes, Longueur attendue (la somme des largeurs) et Lignes conformes, avec Toutes les lignes sont conformes ou À vérifier. Chaque ligne non conforme est listée avec sa longueur et le nombre de caractères manquants ou en trop (les 20 premières sont affichées). L’aperçu de la première ligne montre les caractères de chaque champ ; le texte au-delà de la dernière largeur apparaît comme Dépassement.';

  @override
  String get helpExampleTitle => 'Exemple';

  @override
  String get helpExampleContent =>
      'Texte des enregistrements :\nABC12345WXYZ\nDEF67890QRST\nGHI1234XYZ\nLargeurs des champs : 3,5,4\nRésultat de l’inspection : À vérifier\nLignes : 3 · Longueur attendue : 12 · Lignes conformes : 2\nLigne 3 · longueur 10 · Il manque 2\nChamp 1 : ABC\nChamp 2 : 12345\nChamp 3 : WXYZ';

  @override
  String get helpLimitsTitle => 'Validations et limites';

  @override
  String get helpLimitsContent =>
      'Saisissez de 1 à 50 largeurs, chacune de 1 à 1000, pour un total d’au plus 10000. Le texte peut compter jusqu’à 1000 lignes et 100000 caractères ; un saut de ligne final est ignoré. La longueur est comptée en caractères, espaces compris. L’app vérifie seulement les positions et les longueurs, pas le sens, le format ni l’encodage des valeurs.';

  @override
  String get helpDataAndPrivacyTitle => 'Données locales et publicités';

  @override
  String get helpDataAndPrivacyContent =>
      'Le texte des enregistrements et les largeurs des champs sont traités uniquement sur votre appareil et ne sont jamais envoyés ni partagés. Vos dernières saisies et le résultat sont enregistrés sur cet appareil et restaurés à la prochaine ouverture de l’app ; Effacer la saisie les supprime. L’app enregistre aussi sur cet appareil la langue et l’apparence choisies. Une bannière publicitaire standard (Google AdMob) s’affiche en bas de l’écran.';

  @override
  String get adPrivacyOptions => 'Confidentialité des publicités';

  @override
  String get adPrivacyError =>
      'Les options de confidentialité sont indisponibles. Réessayez plus tard.';

  @override
  String get copyResultTooltip => 'Copier le résultat';

  @override
  String get shareResultTooltip => 'Partager le résultat';

  @override
  String get resultCopied => 'Résultat copié';

  @override
  String get tryExample => 'Essayer l’exemple';
}
