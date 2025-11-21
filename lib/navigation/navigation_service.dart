import 'package:go_router/go_router.dart';

class NavigationService {
  NavigationService._();
  static final NavigationService instance = NavigationService._();

  GoRouter? _router;
  set router(GoRouter router) => _router = router;
  GoRouter get router => _router!;

  void goNamed(
    String name, {
    Map<String, String>? pathParameters,
    Map<String, String>? queryParameters,
    Object? extra,
  }) {
    router.goNamed(
      name,
      pathParameters: pathParameters ?? const {},
      queryParameters: queryParameters ?? const {},
      extra: extra,
    );
  }

  void pushNamed(
    String name, {
    Map<String, String>? pathParameters,
    Map<String, String>? queryParameters,
    Object? extra,
  }) {
    router.pushNamed(
      name,
      pathParameters: pathParameters ?? const {},
      queryParameters: queryParameters ?? const {},
      extra: extra,
    );
  }

  void safePop() {
    // GoRouter ne fournit pas pop sécurisé sans contexte;
    // les écrans peuvent utiliser context.safePop() existant.
  }
}
