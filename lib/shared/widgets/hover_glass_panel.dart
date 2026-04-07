import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

/// Agrega una reaccion visual al pasar el mouse sobre paneles glass.
class HoverGlassPanel extends StatefulWidget {
  /// Crea un contenedor con animacion de hover reutilizable.
  const HoverGlassPanel({
    super.key,
    required this.child,
    required this.decoration,
    this.padding,
  });

  /// Contenido interno del panel.
  final Widget child;

  /// Decoracion base del panel cuando no hay hover.
  final BoxDecoration decoration;

  /// Espaciado interno opcional del panel.
  final EdgeInsetsGeometry? padding;

  @override
  State<HoverGlassPanel> createState() => _HoverGlassPanelState();
}

class _HoverGlassPanelState extends State<HoverGlassPanel> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    // Leemos la paleta para amplificar el brillo azul cuando hay hover.
    final ThemeData theme = Theme.of(context);
    final SenderSurfacePalette palette = theme.extension<SenderSurfacePalette>()!;

    // Clonamos la decoracion para reforzar borde, sombra y brillo en hover.
    final BoxDecoration activeDecoration = widget.decoration.copyWith(
      border: Border.all(
        color: _isHovered
            ? palette.neonSoftColor.withValues(alpha: 0.92)
            : palette.panelBorderColor.withValues(alpha: 0.56),
        width: _isHovered ? 1.4 : 1,
      ),
      boxShadow: <BoxShadow>[
        ...?widget.decoration.boxShadow,
        if (_isHovered)
          BoxShadow(
            color: palette.neonGlowColor.withValues(alpha: 0.22),
            blurRadius: 28,
            spreadRadius: 1,
          ),
      ],
    );

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedScale(
        scale: _isHovered ? 1.01 : 1,
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          decoration: activeDecoration,
          padding: widget.padding,
          child: widget.child,
        ),
      ),
    );
  }
}
