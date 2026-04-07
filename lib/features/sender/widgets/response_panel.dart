import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/hover_glass_panel.dart';
import '../sender_controller.dart';
import '../sender_models.dart';

/// Muestra la ultima respuesta del backend o el error de transporte.
class ResponsePanel extends StatelessWidget {
  /// Crea el panel visual de respuesta.
  const ResponsePanel({super.key, required this.controller});

  /// Controlador que contiene la respuesta mas reciente.
  final SenderController controller;

  @override
  Widget build(BuildContext context) {
    // Leemos tema, paleta y respuesta actual una sola vez.
    final ThemeData theme = Theme.of(context);
    final SenderSurfacePalette palette = theme.extension<SenderSurfacePalette>()!;
    final SenderResponse? response = controller.latestResponse;

    // Si hubo error usamos color de error; si no, usamos el azul del sistema.
    final Color tone = response?.hasError == true
        ? theme.colorScheme.error
        : palette.neonSoftColor;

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
      padding: const EdgeInsets.all(18),
      child: Padding(
        padding: EdgeInsets.zero,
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
                  color: palette.neonSoftColor,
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
              _BridgeHint(theme: theme, palette: palette),
            ],
          ],
        ),
      ),
    );
  }
}

/// Da una explicacion puntual cuando falta el puente local web.
class _BridgeHint extends StatelessWidget {
  /// Crea el bloque de ayuda para el modo web.
  const _BridgeHint({required this.theme, required this.palette});

  /// Tema actual de la app.
  final ThemeData theme;

  /// Paleta visual extendida del tema activo.
  final SenderSurfacePalette palette;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: palette.codePanelColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: theme.colorScheme.error.withValues(alpha: 0.30),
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

/// Muestra un chip de estado pequeño con borde y brillo azul.
class _StateChip extends StatelessWidget {
  /// Crea un chip compacto de metadatos.
  const _StateChip({
    required this.label,
    required this.value,
    required this.color,
  });

  /// Etiqueta descriptiva del valor.
  final String label;

  /// Valor visible dentro del chip.
  final String value;

  /// Color principal del borde y del texto resaltado.
  final Color color;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final SenderSurfacePalette palette = theme.extension<SenderSurfacePalette>()!;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: palette.chipColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.42)),
        boxShadow: <BoxShadow>[
          BoxShadow(color: color.withValues(alpha: 0.14), blurRadius: 16),
        ],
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

/// Muestra un bloque de texto tecnico para body y errores.
class _ResponseSection extends StatelessWidget {
  /// Crea una seccion de salida reutilizable.
  const _ResponseSection({
    required this.title,
    required this.content,
    this.tone,
  });

  /// Titulo corto del bloque.
  final String title;

  /// Texto que se renderiza dentro del panel.
  final String content;

  /// Color opcional para remarcar errores.
  final Color? tone;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final SenderSurfacePalette palette = theme.extension<SenderSurfacePalette>()!;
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
            color: palette.codePanelColor,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: (tone ?? palette.panelBorderColor).withValues(alpha: 0.42),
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
