import 'package:flutter/material.dart';

import '../../core/config/app_config.dart';
import '../../shared/widgets/app_shell.dart';
import 'sender_controller.dart';
import 'widgets/event_form.dart';
import 'widgets/preset_buttons.dart';
import 'widgets/response_panel.dart';

/// Renders the single-screen sender workflow for phase 1.
class SenderPage extends StatelessWidget {
  /// Creates the sender page with its bound controller.
  const SenderPage({super.key, required this.controller});

  /// Controller that owns the form and request state.
  final SenderController controller;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (BuildContext context, Widget? child) {
        return AppShell(
          title: 'Sender API',
          subtitle:
              'Emite eventos hacia alarma-api desde una base Flutter lista para web, Windows y Android.',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _EndpointBanner(endpoint: AppConfig.eventsUri.toString()),
              const SizedBox(height: 20),
              PresetButtons(controller: controller),
              const SizedBox(height: 20),
              EventForm(controller: controller),
              const SizedBox(height: 20),
              ResponsePanel(controller: controller),
            ],
          ),
        );
      },
    );
  }
}

/// Highlights the fixed backend endpoint used in phase 1.
class _EndpointBanner extends StatelessWidget {
  const _EndpointBanner({required this.endpoint});

  final String endpoint;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: theme.colorScheme.primary.withValues(alpha: 0.08),
        border: Border.all(
          color: theme.colorScheme.primary.withValues(alpha: 0.12),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text('Backend fijo', style: theme.textTheme.titleMedium),
          const SizedBox(height: 6),
          SelectableText(
            endpoint,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontFamily: 'Consolas',
            ),
          ),
        ],
      ),
    );
  }
}
