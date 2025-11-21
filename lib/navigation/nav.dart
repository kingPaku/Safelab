import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

extension NavExt on BuildContext {
  // Labo
  void goLaboHome() => go('/labo/home');
  void goImport() => go('/labo/import');
  void goImportMapping() => go('/labo/import/mapping');
  void goImportSubmission() => go('/labo/import/submission');
  void goImportValidation() => go('/labo/import/validation');
  void goAnalyseLot() => go('/labo/analyse-lot');
  void goHistorique() => go('/labo/historique');
  void goComparaison() => go('/labo/comparaison');
  void goTransfert() => go('/labo/transfert');

  // Chercheur
  void goChercheurHome() => go('/chercheur/espace');
  void goNouvelleCollecte() => go('/chercheur/nouvelle-collecte');
  void goChercheurAnalytics() => go('/chercheur/analytics');
  void goChercheurParams() => go('/chercheur/parametres');
}



