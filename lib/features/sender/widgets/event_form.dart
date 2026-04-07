import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/hover_glass_panel.dart';
import '../sender_controller.dart';
import '../sender_models.dart';

/// Muestra el formulario principal que construye el payload de salida.
class EventForm extends StatefulWidget {
  /// Crea el formulario del sender.
  const EventForm({super.key, required this.controller});

  /// Controlador que expone valores y acciones del flujo.
  final SenderController controller;

  @override
  State<EventForm> createState() => _EventFormState();
}

class _EventFormState extends State<EventForm> {
  late final TextEditingController _eventTypeController;
  late final TextEditingController _messageController;

  @override
  void initState() {
    super.initState();
    _eventTypeController = TextEditingController(text: widget.controller.eventType);
    _messageController = TextEditingController(text: widget.controller.message);
  }

  @override
  void didUpdateWidget(covariant EventForm oldWidget) {
    super.didUpdateWidget(oldWidget);
    _sincronizarTexto(_eventTypeController, widget.controller.eventType);
    _sincronizarTexto(_messageController, widget.controller.message);
  }

  @override
  void dispose() {
    _eventTypeController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Leemos tema y paleta para reutilizar colores del estilo glass/neon.
    final ThemeData theme = Theme.of(context);
    final SenderSurfacePalette palette = theme.extension<SenderSurfacePalette>()!;

    return HoverGlassPanel(
      decoration: _decoracionGlass(palette),
      padding: const EdgeInsets.all(18),
      child: Padding(
        padding: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text('Senal rapida', style: theme.textTheme.titleLarge),
                      const SizedBox(height: 4),
                      Text(
                        'Payload por defecto listo. Solo pulsa el boton.',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: widget.controller.toggleAdvancedEditor,
                  child: Text(
                    widget.controller.isAdvancedEditorVisible
                        ? 'Ocultar detalle'
                        : 'Editar payload',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: palette.codePanelColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: palette.panelBorderColor.withValues(alpha: 0.46),
                ),
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: palette.neonGlowColor.withValues(alpha: 0.12),
                    blurRadius: 18,
                  ),
                ],
              ),
              child: Text(
                'event_type=${widget.controller.eventType} | '
                'message=${widget.controller.message} | '
                'alarm_type=${widget.controller.alarmType.apiValue}',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontFamily: 'Consolas',
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ),
            if (widget.controller.isAdvancedEditorVisible) ...<Widget>[
              const SizedBox(height: 14),
              TextField(
                controller: _eventTypeController,
                onChanged: widget.controller.updateEventType,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'event_type',
                  hintText: 'slot_available',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _messageController,
                onChanged: widget.controller.updateMessage,
                keyboardType: TextInputType.multiline,
                maxLines: 2,
                minLines: 1,
                decoration: const InputDecoration(
                  labelText: 'message',
                  hintText: 'Cupo disponible',
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<AlarmType>(
                initialValue: widget.controller.alarmType,
                dropdownColor: palette.codePanelColor,
                items: AlarmType.values
                    .map(
                      (AlarmType alarmType) => DropdownMenuItem<AlarmType>(
                        value: alarmType,
                        child: Text('${alarmType.label} (${alarmType.apiValue})'),
                      ),
                    )
                    .toList(),
                onChanged: (AlarmType? value) {
                  if (value != null) {
                    widget.controller.updateAlarmType(value);
                  }
                },
                decoration: const InputDecoration(labelText: 'alarm_type'),
              ),
            ],
            if (widget.controller.validationMessage != null) ...<Widget>[
              const SizedBox(height: 12),
              Text(
                widget.controller.validationMessage!,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: widget.controller.isLoading
                    ? null
                    : () => widget.controller.sendEvent(),
                icon: widget.controller.isLoading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.notifications_active_rounded),
                label: Text(widget.controller.isLoading ? 'Enviando...' : 'Enviar senal'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Mantiene sincronizados los campos visibles con el estado del controlador.
  void _sincronizarTexto(TextEditingController textController, String value) {
    if (textController.text == value) {
      return;
    }
    textController.value = textController.value.copyWith(
      text: value,
      selection: TextSelection.collapsed(offset: value.length),
      composing: TextRange.empty,
    );
  }

  /// Reutiliza una decoracion de vidrio azul para paneles principales.
  BoxDecoration _decoracionGlass(SenderSurfacePalette palette) {
    return BoxDecoration(
      color: palette.cardColor,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: palette.panelBorderColor.withValues(alpha: 0.56)),
      boxShadow: <BoxShadow>[
        BoxShadow(
          color: palette.neonGlowColor.withValues(alpha: 0.16),
          blurRadius: 22,
        ),
      ],
    );
  }
}
