import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/hover_glass_panel.dart';
import '../sender_controller.dart';

/// Muestra accesos rapidos para cambiar el preset del payload.
class PresetButtons extends StatelessWidget {
  /// Crea la fila de acciones preconfiguradas.
  const PresetButtons({super.key, required this.controller});

  /// Controlador que recibe los cambios de preset.
  final SenderController controller;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final SenderSurfacePalette palette = theme.extension<SenderSurfacePalette>()!;

    return HoverGlassPanel(
      decoration: BoxDecoration(
        color: palette.cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: palette.panelBorderColor.withValues(alpha: 0.56)),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: palette.neonGlowColor.withValues(alpha: 0.12),
            blurRadius: 22,
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Wrap(
        spacing: 12,
        runSpacing: 8,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: <Widget>[
          Text('Presets', style: theme.textTheme.titleMedium),
          OutlinedButton.icon(
            onPressed: controller.applyUrgentPreset,
            icon: const Icon(Icons.warning_amber_rounded),
            label: const Text('Urgente'),
          ),
          OutlinedButton.icon(
            onPressed: controller.applySoftPreset,
            icon: const Icon(Icons.waves_rounded),
            label: const Text('Suave'),
          ),
        ],
      ),
    );
  }
}
