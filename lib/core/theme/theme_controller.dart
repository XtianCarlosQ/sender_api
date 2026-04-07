import 'package:flutter/material.dart';

/// Controla el cambio entre tema claro y tema oscuro.
class ThemeController extends ChangeNotifier {
  /// Indica si el tema activo es oscuro.
  bool _isDarkMode = false;

  /// Expone si la interfaz esta usando el tema oscuro.
  bool get isDarkMode => _isDarkMode;

  /// Devuelve el `ThemeMode` que consumira `MaterialApp`.
  ThemeMode get themeMode => _isDarkMode ? ThemeMode.dark : ThemeMode.light;

  /// Alterna entre tema claro y oscuro y refresca la UI.
  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }
}
