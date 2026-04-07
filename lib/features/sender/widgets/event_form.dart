import 'package:flutter/material.dart';

import '../sender_controller.dart';
import '../sender_models.dart';

/// Displays the main event form used to build the outgoing payload.
class EventForm extends StatefulWidget {
  /// Creates the sender event form.
  const EventForm({super.key, required this.controller});

  /// Controller that provides current values and mutations.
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
    _syncControllerValue(_eventTypeController, widget.controller.eventType);
    _syncControllerValue(_messageController, widget.controller.message);
  }

  @override
  void dispose() {
    _eventTypeController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('Enviar evento', style: theme.textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(
              'Completa el payload esperado por alarma-api y envia una prueba directa al endpoint /events.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _eventTypeController,
              onChanged: widget.controller.updateEventType,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'event_type',
                hintText: 'manual_trigger',
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _messageController,
              onChanged: widget.controller.updateMessage,
              keyboardType: TextInputType.multiline,
              maxLines: 4,
              minLines: 3,
              decoration: const InputDecoration(
                labelText: 'message',
                hintText: 'Prueba desde Sender API',
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<AlarmType>(
              initialValue: widget.controller.alarmType,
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
            if (widget.controller.validationMessage != null) ...<Widget>[
              const SizedBox(height: 16),
              Text(
                widget.controller.validationMessage!,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
            const SizedBox(height: 24),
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
                    : const Icon(Icons.send_rounded),
                label: Text(widget.controller.isLoading ? 'Enviando...' : 'Enviar evento'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Keeps visible text fields aligned with preset-driven controller changes.
  void _syncControllerValue(TextEditingController textController, String value) {
    if (textController.text == value) {
      return;
    }
    textController.value = textController.value.copyWith(
      text: value,
      selection: TextSelection.collapsed(offset: value.length),
      composing: TextRange.empty,
    );
  }
}
