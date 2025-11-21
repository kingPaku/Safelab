import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '/auth/base_auth_user_provider.dart';

import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';
import 'package:go_router/go_router.dart';
import '/pages/force_change_password.dart';
import '/pages/chercheur_widget/para_chercheur/edit_profile_widget.dart';
import '/pages/chercheur_widget/espace_chercheur/mes_collectes_widget.dart';
import '/pages/chercheur_widget/espace_chercheur/scanner_ocr_widget.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  // Simple indicateur du rôle courant pour l’affichage
  // Valeurs possibles: 'chercheur' | 'labo'
  String currentRole = 'chercheur';
  void setRole(String role) {
    if (role == currentRole) return;
    currentRole = role;
    notifyListeners();
  }

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: SplashWidget.routePath,
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) => appStateNotifier.loggedIn
          ? ParaChercheurWidget()
          : AuthenttificationWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) => appStateNotifier.loggedIn
              ? ParaChercheurWidget()
              : AuthenttificationWidget(),
        ),
        FFRoute(
          name: SplashWidget.routeName,
          path: SplashWidget.routePath,
          builder: (context, params) => SplashWidget(),
        ),
        FFRoute(
          name: AuthenttificationWidget.routeName,
          path: AuthenttificationWidget.routePath,
          builder: (context, params) => AuthenttificationWidget(),
        ),
        FFRoute(
          name: ModuleComparaisonWidget.routeName,
          path: ModuleComparaisonWidget.routePath,
          builder: (context, params) => ModuleComparaisonWidget(),
        ),
        FFRoute(
          name: HistoriquePageLaboWidget.routeName,
          path: HistoriquePageLaboWidget.routePath,
          builder: (context, params) => HistoriquePageLaboWidget(),
        ),
        FFRoute(
          name: ParaChercheurWidget.routeName,
          path: ParaChercheurWidget.routePath,
          builder: (context, params) => ParaChercheurWidget(),
        ),
        FFRoute(
          name: ExportationPageWidget.routeName,
          path: ExportationPageWidget.routePath,
          builder: (context, params) => ExportationPageWidget(),
        ),
        FFRoute(
          name: RGPDPageWidget.routeName,
          path: RGPDPageWidget.routePath,
          builder: (context, params) => RGPDPageWidget(),
        ),
        FFRoute(
          name: AnalyseLotWidget.routeName,
          path: AnalyseLotWidget.routePath,
          builder: (context, params) => AnalyseLotWidget(),
        ),
        FFRoute(
          name: ImportWidgetWidget.routeName,
          path: ImportWidgetWidget.routePath,
          builder: (context, params) => ImportWidgetWidget(),
        ),
        FFRoute(
          name: MappingWidWidget.routeName,
          path: MappingWidWidget.routePath,
          builder: (context, params) => MappingWidWidget(),
        ),
        FFRoute(
          name: ValidationPagWidget.routeName,
          path: ValidationPagWidget.routePath,
          builder: (context, params) => ValidationPagWidget(),
        ),
        FFRoute(
          name: AnalyticChercheurWidget.routeName,
          path: AnalyticChercheurWidget.routePath,
          builder: (context, params) => AnalyticChercheurWidget(),
        ),
        FFRoute(
          name: LaboHomeWidget.routeName,
          path: LaboHomeWidget.routePath,
          builder: (context, params) => LaboHomeWidget(),
        ),
        FFRoute(
          name: MesImportsWidget.routeName,
          path: MesImportsWidget.routePath,
          builder: (context, params) => MesImportsWidget(),
        ),
        FFRoute(
          name: MesResultatsWidget.routeName,
          path: MesResultatsWidget.routePath,
          builder: (context, params) => MesResultatsWidget(),
        ),
        FFRoute(
          name: TransfertEtablissementWidget.routeName,
          path: TransfertEtablissementWidget.routePath,
          builder: (context, params) => TransfertEtablissementWidget(),
        ),
        FFRoute(
          name: SoumissionWidWidget.routeName,
          path: SoumissionWidWidget.routePath,
          builder: (context, params) => SoumissionWidWidget(),
        ),
        FFRoute(
          name: EspaceChercheurWidget.routeName,
          path: EspaceChercheurWidget.routePath,
          builder: (context, params) => EspaceChercheurWidget(),
        ),
        FFRoute(
          name: NouvellCollecteWidget.routeName,
          path: NouvellCollecteWidget.routePath,
          builder: (context, params) => NouvellCollecteWidget(),
        ),
        FFRoute(
          name: EditProfileWidget.routeName,
          path: EditProfileWidget.routePath,
          builder: (context, params) => EditProfileWidget(),
        ),
        FFRoute(
          name: ForceChangePassword.routeName,
          path: ForceChangePassword.routePath,
          builder: (context, params) => ForceChangePassword(),
        ),
        FFRoute(
          name: MesCollectesWidget.routeName,
          path: MesCollectesWidget.routePath,
          builder: (context, params) => MesCollectesWidget(),
        ),
        FFRoute(
          name: ScannerOcrWidget.routeName,
          path: ScannerOcrWidget.routePath,
          builder: (context, params) => ScannerOcrWidget(),
        ),
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) => null;
      // !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
      //     ? null
      //     : pushNamed(
      //         name,
      //         pathParameters: pathParameters,
      //         queryParameters: queryParameters,
      //         extra: extra,
      //       );

  void safePop() {
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/authenttification';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? Container(
                  color: Colors.transparent,
                  child: Image.asset(
                    'assets/images/glua.png',
                    fit: BoxFit.cover,
                  ),
                )
              : page;

          final transitionInfo = state.transitionInfo;
          // Barre persistante en bas, sauf sur Splash/Auth
          final hideBar = state.matchedLocation == SplashWidget.routePath ||
              state.matchedLocation == AuthenttificationWidget.routePath;
          final wrapped = hideBar
              ? child
              : Stack(
                  children: [
                    Positioned.fill(child: child),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: _RoleSwitchBar(),
                    )
                  ],
                );

          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: wrapped,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(key: state.pageKey, child: wrapped);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class _RoleSwitchBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final router = GoRouter.of(context);
    final appState = AppStateNotifier.instance;
    final isChercheur = appState.currentRole == 'chercheur';

    void goChercheur() {
      appState.setRole('chercheur');
      final loc = router.routerDelegate.currentConfiguration.last.matchedLocation;
      if (loc != EspaceChercheurWidget.routePath) {
        router.go(EspaceChercheurWidget.routePath);
      }
    }

    void goLabo() {
      appState.setRole('labo');
      final loc = router.routerDelegate.currentConfiguration.last.matchedLocation;
      if (loc != LaboHomeWidget.routePath) {
        router.go(LaboHomeWidget.routePath);
      }
    }

    return Material(
      elevation: 8,
      color: Colors.white,
      child: SafeArea(
        top: false,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(
              top: BorderSide(color: Colors.black12, width: 1),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _RoleButton(
                label: 'Chercheur',
                icon: Icons.science_outlined,
                selected: isChercheur,
                onTap: goChercheur,
              ),
              _RoleButton(
                label: 'Labo',
                icon: Icons.biotech_outlined,
                selected: !isChercheur,
                onTap: goLabo,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _RoleButton({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = selected ? const Color(0xFF99381B) : Colors.black54;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Row(
          children: [
            Icon(icon, color: color),
            SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
