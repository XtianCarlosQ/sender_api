import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../core/theme/theme_controller.dart';

/// Proporciona la envoltura visual compartida por la interfaz principal.
class AppShell extends StatelessWidget {
  /// Crea la estructura general con cabecera compacta y contenedor principal.
  const AppShell({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
    required this.themeController,
  });

  /// Titulo principal mostrado arriba de la accion.
  final String title;

  /// Texto secundario que explica el objetivo de la pantalla.
  final String subtitle;

  /// Contenido principal de la pantalla.
  final Widget child;

  /// Controlador que alterna entre tema claro y oscuro.
  final ThemeController themeController;

  @override
  Widget build(BuildContext context) {
    // Leemos el tema actual una sola vez para reutilizar sus colores y textos.
    final ThemeData theme = Theme.of(context);

    // Leemos la extension personalizada con colores de paneles y fondo.
    final SenderSurfacePalette surfacePalette =
        theme.extension<SenderSurfacePalette>()!;

    // El contenedor central se mantiene estrecho para priorizar el boton y el
    // estado importante sin obligarte a recorrer demasiado la vista.
    return Scaffold(
      body: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: <Color>[
              theme.scaffoldBackgroundColor,
              surfacePalette.headerGradientSecondary,
              surfacePalette.headerGradientTertiary,
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: surfacePalette.panelColor,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: theme.colorScheme.outline.withValues(alpha: 0.12),
                    ),
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: surfacePalette.shadowColor,
                        blurRadius: 24,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(title, style: theme.textTheme.headlineMedium),
                                const SizedBox(height: 6),
                                Text(subtitle, style: theme.textTheme.bodyLarge),
                              ],
                            ),
                          ),
                          IconButton.filledTonal(
                            onPressed: themeController.toggleTheme,
                            tooltip: themeController.isDarkMode
                                ? 'Cambiar a tema claro'
                                : 'Cambiar a tema oscuro',
                            icon: Icon(
                              themeController.isDarkMode
                                  ? Icons.light_mode_rounded
                                  : Icons.dark_mode_rounded,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      child,
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
