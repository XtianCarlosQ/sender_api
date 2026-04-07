import 'package:flutter/foundation.dart';

/// Centralizes backend settings used by the sender app.
abstract final class AppConfig {
  /// Base URL for the existing alarma-api backend.
  static const String baseUrl = 'https://alarma-api.onrender.com';

  /// Local bridge used only by Flutter web to avoid browser CORS blocking.
  static const String localWebBridgeBaseUrl = 'http://127.0.0.1:8787';

  /// Relative endpoint that receives sender events.
  static const String eventsPath = '/events';

  /// Network timeout for outbound requests.
  static const Duration requestTimeout = Duration(seconds: 20);

  /// Real remote endpoint that finally receives the alarm signal.
  static Uri get remoteEventsUri => Uri.parse('$baseUrl$eventsPath');

  /// Local helper endpoint used by the browser build to bypass CORS locally.
  static Uri get localWebBridgeUri => Uri.parse('$localWebBridgeBaseUrl$eventsPath');

  /// Chooses the URL that the current platform should hit.
  static Uri get activeEventsUri {
    // Browsers enforce CORS, so the web build talks to a local helper bridge.
    // Desktop and mobile can call the remote API directly.
    return kIsWeb ? localWebBridgeUri : remoteEventsUri;
  }

  /// Indicates whether the current platform needs the local bridge.
  static bool get usesLocalWebBridge => kIsWeb;
}
