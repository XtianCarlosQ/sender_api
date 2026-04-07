import 'dart:async';
import 'dart:convert';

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
      final http.Response response = await _httpClient
          .post(
            AppConfig.eventsUri,
            headers: const <String, String>{
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: jsonEncode(payload.toJson()),
          )
          .timeout(AppConfig.requestTimeout);

      return SenderResponse(
        statusCode: response.statusCode,
        body: response.body,
      );
    } on TimeoutException {
      return const SenderResponse(
        errorMessage: 'La solicitud excedio el tiempo de espera configurado.',
      );
    } on http.ClientException catch (error) {
      return SenderResponse(
        errorMessage: 'Error de cliente HTTP: ${error.message}',
      );
    } catch (error) {
      return SenderResponse(
        errorMessage: 'No fue posible enviar el evento: $error',
      );
    }
  }

  /// Releases HTTP resources when the app shuts down.
  void close() {
    _httpClient.close();
  }
}
