import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'core/theme/theme_controller.dart';
import 'features/sender/sender_api_client.dart';
import 'features/sender/sender_controller.dart';
import 'features/sender/sender_page.dart';

/// Configura la app raiz e inyecta los controladores principales.
class SenderApp extends StatefulWidget {
  /// Crea la raiz de la aplicacion.
  const SenderApp({super.key});

  @override
  State<SenderApp> createState() => _SenderAppState();
}

class _SenderAppState extends State<SenderApp> {
  late final SenderController _senderController;
  late final ThemeController _themeController;

  @override
  void initState() {
    super.initState();

    // Creamos el controlador de envio una sola vez para conservar el estado.
    _senderController = SenderController(apiClient: SenderApiClient());

    // Creamos el controlador visual que alterna entre claro y oscuro.
    _themeController = ThemeController();
  }

  @override
  void dispose() {
    // Liberamos ambos controladores cuando la app se destruye.
    _senderController.dispose();
    _themeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Escuchamos cambios de tema para reconstruir `MaterialApp`.
    return ListenableBuilder(
      listenable: _themeController,
      builder: (BuildContext context, Widget? child) {
        return MaterialApp(
          title: 'Sender API',
          debugShowCheckedModeBanner: false,
          themeMode: _themeController.themeMode,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          home: SenderPage(
            controller: _senderController,
            themeController: _themeController,
          ),
        );
      },
    );
  }
}
