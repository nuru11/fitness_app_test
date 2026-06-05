import 'package:flutter/foundation.dart';

/// Lets simple screens rebuild when local progress changes (no Provider dependency).
class AppRefresh extends ChangeNotifier {
  AppRefresh._();
  static final AppRefresh instance = AppRefresh._();

  void bump() => notifyListeners();
}
