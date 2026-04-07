import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/sender/sender_api_client.dart';
import 'features/sender/sender_controller.dart';
import 'features/sender/sender_page.dart';

/// Configures the root Material app and injects the sender controller.
class SenderApp extends StatefulWidget {
  /// Creates the application root.
  const SenderApp({super.key});

  @override
  State<SenderApp> createState() => _SenderAppState();
}

class _SenderAppState extends State<SenderApp> {
  late final SenderController _controller;

  @override
  void initState() {
    super.initState();
    _controller = SenderController(apiClient: SenderApiClient());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sender API',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: SenderPage(controller: _controller),
    );
  }
}
