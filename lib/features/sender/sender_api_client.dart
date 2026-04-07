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

      // We send the request to the fixed backend endpoint configured for phase 1.
      final http.Response response = await _httpClient
          .post(
            AppConfig.eventsUri,
            headers: const <String, String>{
              // `application/json` is the correct content type for the backend.
              'Content-Type': 'application/json',
            },
            // The request body is the JSON string created a few lines above.
            body: encodedBody,
          )
          // We keep a timeout so the UI does not stay loading forever.
          .timeout(AppConfig.requestTimeout);

      // If the browser or runtime allows the request to finish, we expose the
      // raw status code and body so the operator can inspect the API response.
      return SenderResponse(
        statusCode: response.statusCode,
        body: response.body,
      );
    } on TimeoutException {
      // This branch means the request was sent but took too long to answer.
      return const SenderResponse(
        errorMessage: 'La solicitud excedio el tiempo de espera configurado.',
      );
    } on http.ClientException catch (error) {
      // In Flutter web, a failed CORS preflight usually surfaces as a generic
      // client exception like `XMLHttpRequest error` or `Failed to fetch`.
      if (kIsWeb) {
        return SenderResponse(
          errorMessage: _buildWebCorsMessage(originalMessage: error.message),
        );
      }

      // In desktop/mobile, this is more likely a connectivity or transport issue.
      return SenderResponse(
        errorMessage: 'Error de cliente HTTP: ${error.message}',
      );
    } catch (error) {
      // Some browser errors arrive here as a generic exception instead of as an
      // HTTP client exception, so we still explain the CORS scenario explicitly.
      if (kIsWeb && error.toString().contains('Failed to fetch')) {
        return SenderResponse(
          errorMessage: _buildWebCorsMessage(originalMessage: error.toString()),
        );
      }

      // Any other unexpected error is returned as plain diagnostic text.
      return SenderResponse(
        errorMessage: 'No fue posible enviar el evento: $error',
      );
    }
  }

  /// Releases HTTP resources when the app shuts down.
  void close() {
    _httpClient.close();
  }

  /// Explains why a browser can fail while PowerShell or mobile still work.
  String _buildWebCorsMessage({required String originalMessage}) {
    // Browsers enforce the Same-Origin Policy. If the backend does not allow the
    // web app origin, the browser blocks the POST before the app receives a real
    // HTTP response. PowerShell does not apply that browser rule.
    return 'Error de CORS en web. El navegador bloqueo la solicitud desde '
        '${Uri.base.origin} hacia ${AppConfig.baseUrl}. '
        'La API necesita permitir ese origen en Access-Control-Allow-Origin '
        'y responder correctamente al preflight OPTIONS. '
        'Detalle tecnico: $originalMessage';
  }
}
