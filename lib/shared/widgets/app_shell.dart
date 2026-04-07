import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../core/theme/theme_controller.dart';
import 'hover_glass_panel.dart';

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

    // Leemos la extension personalizada con colores de paneles y brillos.
    final SenderSurfacePalette palette = theme.extension<SenderSurfacePalette>()!;

    // El contenedor central se mantiene estrecho para priorizar el boton y el
    // estado importante sin obligarte a recorrer demasiado la vista.
    return Scaffold(
      body: Stack(
        children: <Widget>[
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: <Color>[
                  theme.scaffoldBackgroundColor,
                  palette.headerGradientSecondary,
                  palette.headerGradientTertiary,
                ],
              ),
            ),
            child: const SizedBox.expand(),
          ),
          Positioned(
            top: -80,
            right: -40,
            child: _GlowOrb(color: palette.neonGlowColor, size: 220),
          ),
          Positioned(
            top: 120,
            left: -50,
            child: _GlowOrb(color: palette.neonSoftColor, size: 160),
          ),
          Positioned(
            bottom: -70,
            right: 40,
            child: _GlowOrb(color: palette.neonGlowColor.withValues(alpha: 0.7), size: 180),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 600),
                child: HoverGlassPanel(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: palette.panelColor,
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(
                        color: palette.panelBorderColor.withValues(alpha: 0.72),
                      ),
                      boxShadow: <BoxShadow>[
                        BoxShadow(
                          color: palette.shadowColor,
                          blurRadius: 30,
                          spreadRadius: 2,
                        ),
                        BoxShadow(
                          color: palette.neonGlowColor.withValues(alpha: 0.16),
                          blurRadius: 48,
                          spreadRadius: 1,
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
                            Container(
                              decoration: BoxDecoration(
                                color: palette.chipColor,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: palette.panelBorderColor.withValues(alpha: 0.48),
                                ),
                              ),
                              child: IconButton.filledTonal(
                                onPressed: themeController.toggleTheme,
                                tooltip: themeController.isDarkMode
                                    ? 'Cambiar a tema claro'
                                    : 'Cambiar a tema oscuro',
                                style: IconButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  foregroundColor: palette.neonSoftColor,
                                ),
                                icon: Icon(
                                  themeController.isDarkMode
                                      ? Icons.light_mode_rounded
                                      : Icons.dark_mode_rounded,
                                ),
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
        ],
      ),
    );
  }
}

/// Dibuja un halo azul difuminado para reforzar el look neon.
class _GlowOrb extends StatelessWidget {
  /// Crea una esfera de luz desenfocada.
  const _GlowOrb({required this.color, required this.size});

  /// Color principal del halo.
  final Color color;

  /// Tamano visual de la esfera.
  final double size;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: <Color>[
              color.withValues(alpha: 0.38),
              color.withValues(alpha: 0.18),
              Colors.transparent,
            ],
          ),
        ),
      ),
    );
  }
}
