import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../../core/config/app_config.dart';
import 'sender_models.dart';

/// Sends event payloads to the existing alarma-api backend.
class SenderApiClient {
  /// Creates a client with an optional injected HTTP client for testing.
  SenderApiClient({http.Client? httpClient}) : _httpClient = httpClient ?? http.Client();

  final http.Client _httpClient;

  /// Posts a sender payload and captures the backend response for the UI.
  Future<SenderResponse> sendEvent(SenderPayload payload) async {
    try {
      // We encode the Dart model as JSON because the FastAPI backend expects a
      // JSON body with `event_type`, `message`, and `alarm_type`.
      final String encodedBody = jsonEncode(payload.toJson());

      // We choose the active endpoint based on platform:
      // - web -> local bridge that forwards to the real API
      // - desktop/mobile -> direct request to the real API
      final http.Response response = await _httpClient
          .post(
            AppConfig.activeEventsUri,
            headers: const <String, String>{
              // `application/json` is the correct content type for the backend.
              'Content-Type': 'application/json',
            },
            // The request body is the JSON string created a few lines above.
            body: encodedBody,
          )
          // We keep a timeout so the UI does not stay loading forever.
          .timeout(AppConfig.requestTimeout);

      // If the runtime allows the request to finish, we expose the raw status
      // code and body so the operator can inspect the API response.
      return SenderResponse(statusCode: response.statusCode, body: response.body);
    } on TimeoutException {
      // This branch means the request was sent but took too long to answer.
      return const SenderResponse(
        errorMessage: 'La solicitud excedio el tiempo de espera configurado.',
      );
    } on http.ClientException catch (error) {
      // In Flutter web, the most likely local failure is that the helper bridge
      // is not running yet. Without that bridge, the browser cannot reach the
      // remote API directly because of CORS.
      if (kIsWeb) {
        return SenderResponse(
          errorMessage: _buildWebBridgeMessage(originalMessage: error.message),
        );
      }

      // In desktop/mobile, this is more likely a connectivity or transport issue.
      return SenderResponse(errorMessage: 'Error de cliente HTTP: ${error.message}');
    } catch (error) {
      // Some browser errors arrive here as a generic exception instead of as an
      // HTTP client exception, so we still explain the local bridge scenario.
      if (kIsWeb && error.toString().contains('Failed to fetch')) {
        return SenderResponse(
          errorMessage: _buildWebBridgeMessage(originalMessage: error.toString()),
        );
      }

      // Any other unexpected error is returned as plain diagnostic text.
      return SenderResponse(errorMessage: 'No fue posible enviar el evento: $error');
    }
  }

  /// Releases HTTP resources when the app shuts down.
  void close() {
    _httpClient.close();
  }

  /// Explains the required local bridge for the web build.
  String _buildWebBridgeMessage({required String originalMessage}) {
    // The browser build uses a local proxy bridge on port 8787. That helper is
    // what forwards the JSON body to the real API without modifying alarma-api.
    return 'No fue posible conectar con el puente local web en '
        '${AppConfig.localWebBridgeBaseUrl}. '
        'Inicia primero `python tools/sender_bridge.py` y luego abre la app con '
        '`flutter run -d chrome`. '
        'Detalle tecnico: $originalMessage';
  }
}
