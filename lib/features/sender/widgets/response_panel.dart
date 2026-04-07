import 'package:flutter/material.dart';

import '../sender_controller.dart';
import '../sender_models.dart';

/// Shows the latest backend response, loading state, or transport error.
class ResponsePanel extends StatelessWidget {
  /// Creates the response visualization panel.
  const ResponsePanel({super.key, required this.controller});

  /// Controller that owns the latest response snapshot.
  final SenderController controller;

  @override
  Widget build(BuildContext context) {
    // We read the theme once so all child widgets share the same visual tokens.
    final ThemeData theme = Theme.of(context);
    // We cache the latest response because several sections use the same object.
    final SenderResponse? response = controller.latestResponse;
    // Errors use the error color; successful or idle states keep the primary one.
    final Color tone = response?.hasError == true
        ? theme.colorScheme.error
        : theme.colorScheme.primary;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('Respuesta', style: theme.textTheme.titleLarge),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 8,
              children: <Widget>[
                _StateChip(
                  label: 'Estado',
                  value: controller.isLoading ? 'loading' : 'idle',
                  color: theme.colorScheme.secondary,
                ),
                _StateChip(
                  label: 'Status',
                  value: response?.statusCode?.toString() ?? '--',
                  color: tone,
                ),
              ],
            ),
            const SizedBox(height: 12),
            _ResponseSection(
              title: 'Body',
              content: response?.body.isNotEmpty == true
                  ? response!.body
                  : 'Sin body todavia.',
            ),
            const SizedBox(height: 12),
            _ResponseSection(
              title: 'Errores',
              content: response?.errorMessage ?? 'Sin errores de transporte.',
              tone: response?.hasError == true ? theme.colorScheme.error : null,
            ),
            if (response?.isWebBridgeError == true || response?.isCorsError == true) ...<Widget>[
              const SizedBox(height: 12),
              _BridgeHint(theme: theme),
            ],
          ],
        ),
      ),
    );
  }
}

/// Gives the learner a focused explanation when the web helper is missing.
class _BridgeHint extends StatelessWidget {
  const _BridgeHint({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.error.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: theme.colorScheme.error.withValues(alpha: 0.18),
        ),
      ),
      child: Text(
        'Modo web: antes de pulsar el boton inicia `python tools/sender_bridge.py`. '
        'Ese puente local recibe el JSON desde el navegador y lo reenvia a alarma-api.',
        style: theme.textTheme.bodyMedium,
      ),
    );
  }
}

/// Small metadata chip used by the response panel summary.
class _StateChip extends StatelessWidget {
  const _StateChip({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(16),
      ),
      child: RichText(
        text: TextSpan(
          style: theme.textTheme.bodyMedium,
          children: <InlineSpan>[
            TextSpan(text: '$label: '),
            TextSpan(
              text: value,
              style: TextStyle(fontWeight: FontWeight.w700, color: color),
            ),
          ],
        ),
      ),
    );
  }
}

/// Scrollable text section used for raw body and error outputs.
class _ResponseSection extends StatelessWidget {
  const _ResponseSection({
    required this.title,
    required this.content,
    this.tone,
  });

  final String title;
  final String content;
  final Color? tone;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(title, style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          constraints: const BoxConstraints(minHeight: 68),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFF6F4EF),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: (tone ?? theme.colorScheme.primary).withValues(alpha: 0.12),
            ),
          ),
          child: SelectableText(
            content,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontFamily: 'Consolas',
              color: tone,
            ),
          ),
        ),
      ],
    );
  }
}
