abstract final class WidgetLaunchService {
  static String? _pendingRoute;

  static void setPending(String route) => _pendingRoute = route;

  static String? consumePending() {
    final route = _pendingRoute;
    _pendingRoute = null;
    return route;
  }
}
