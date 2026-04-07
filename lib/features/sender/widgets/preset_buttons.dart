import 'package:flutter/material.dart';

import '../sender_controller.dart';

/// Exposes one-tap payload presets for the fastest sending flow.
class PresetButtons extends StatelessWidget {
  /// Creates the preset actions row.
  const PresetButtons({super.key, required this.controller});

  /// Controller that receives preset commands.
  final SenderController controller;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: <Widget>[
        Text('Presets rapidos', style: theme.textTheme.titleMedium),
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
    );
  }
}
