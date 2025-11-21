import '/index.dart';

/// Regroupe les noms de routes exposés par les widgets existants.
/// Utilise des getters afin de rester aligné automatiquement si un nom change côté widget.
class AppRoutes {
  AppRoutes._();

  static String get splash => SplashWidget.routeName;
  static String get authentification => AuthenttificationWidget.routeName;
  static String get paraChercheur => ParaChercheurWidget.routeName;
  static String get laboHome => LaboHomeWidget.routeName;
  static String get moduleComparaison => ModuleComparaisonWidget.routeName;
  static String get historiqueLabo => HistoriquePageLaboWidget.routeName;
  static String get exportation => ExportationPageWidget.routeName;
  static String get rgpd => RGPDPageWidget.routeName;
  static String get analyseLot => AnalyseLotWidget.routeName;
  static String get importWizard => ImportWidgetWidget.routeName;
  static String get mappingWizard => MappingWidWidget.routeName;
  static String get validationWizard => ValidationPagWidget.routeName;
  static String get analyticChercheur => AnalyticChercheurWidget.routeName;
  static String get transfertEtablissement => TransfertEtablissementWidget.routeName;
  static String get soumissionWizard => SoumissionWidWidget.routeName;
  static String get espaceChercheur => EspaceChercheurWidget.routeName;
  static String get nouvelleCollecte => NouvellCollecteWidget.routeName;
}
