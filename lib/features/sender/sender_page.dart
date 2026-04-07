import 'package:flutter/material.dart';

import '../../core/config/app_config.dart';
import '../../core/theme/theme_controller.dart';
import '../../shared/widgets/app_shell.dart';
import '../../shared/widgets/hover_glass_panel.dart';
import 'sender_controller.dart';
import 'widgets/event_form.dart';
import 'widgets/preset_buttons.dart';
import 'widgets/response_panel.dart';

/// Renderiza el flujo principal de envio para la fase actual.
class SenderPage extends StatelessWidget {
  /// Crea la pagina del sender enlazada a sus controladores.
  const SenderPage({
    super.key,
    required this.controller,
    required this.themeController,
  });

  /// Controlador que contiene el estado del formulario y la respuesta.
  final SenderController controller;

  /// Controlador que alterna entre tema claro y oscuro.
  final ThemeController themeController;

  @override
  Widget build(BuildContext context) {
    // Escuchamos el controlador para redibujar la pantalla cuando cambia el
    // payload, el loading o la respuesta del backend.
    return ListenableBuilder(
      listenable: controller,
      builder: (BuildContext context, Widget? child) {
        return AppShell(
          title: 'Sender API',
          subtitle: 'Un clic para enviar la senal por defecto a tu alarma.',
          themeController: themeController,
          child: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              // En pantallas anchas distribuimos las cards en varias columnas.
              final bool isWide = constraints.maxWidth >= 920;
              final bool isMedium = constraints.maxWidth >= 640;

              final double availableWidth = constraints.maxWidth;
              final double wideCardWidth = (availableWidth - 12) / 2;

              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: <Widget>[
                  SizedBox(
                    width: availableWidth,
                    child: _EndpointBanner(
                      endpoint: AppConfig.activeEventsUri.toString(),
                      remoteEndpoint: AppConfig.remoteEventsUri.toString(),
                      usesLocalBridge: AppConfig.usesLocalWebBridge,
                    ),
                  ),
                  SizedBox(
                    width: isWide ? wideCardWidth : availableWidth,
                    child: EventForm(controller: controller),
                  ),
                  SizedBox(
                    width: isWide ? wideCardWidth : availableWidth,
                    child: ResponsePanel(controller: controller),
                  ),
                  if (controller.isAdvancedEditorVisible)
                    SizedBox(
                      width: isMedium ? availableWidth : availableWidth,
                      child: PresetButtons(controller: controller),
                    ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}

/// Muestra el endpoint activo segun la plataforma actual.
class _EndpointBanner extends StatelessWidget {
  const _EndpointBanner({
    required this.endpoint,
    required this.remoteEndpoint,
    required this.usesLocalBridge,
  });

  final String endpoint;
  final String remoteEndpoint;
  final bool usesLocalBridge;

  @override
  Widget build(BuildContext context) {
    // Leemos el tema para reutilizar su paleta actual.
    final ThemeData theme = Theme.of(context);

    return HoverGlassPanel(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: theme.colorScheme.primary.withValues(alpha: 0.08),
        border: Border.all(
          color: theme.colorScheme.secondary.withValues(alpha: 0.42),
        ),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: theme.colorScheme.secondary.withValues(alpha: 0.12),
            blurRadius: 18,
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: SizedBox(
        width: double.infinity,
        child: Text(
          usesLocalBridge
              ? 'Web -> puente local: $endpoint -> remoto final: $remoteEndpoint'
              : 'Remoto: $endpoint',
          style: theme.textTheme.bodyMedium?.copyWith(
            fontFamily: 'Consolas',
            color: theme.colorScheme.onSurface,
          ),
        ),
      ),
    );
  }
}
