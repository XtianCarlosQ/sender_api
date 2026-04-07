/// Centralizes backend settings used by the sender app.
abstract final class AppConfig {
  /// Base URL for the existing alarma-api backend.
  static const String baseUrl = 'https://alarma-api.onrender.com';

  /// Relative endpoint that receives sender events.
  static const String eventsPath = '/events';

  /// Network timeout for outbound requests.
  static const Duration requestTimeout = Duration(seconds: 20);

  /// Full endpoint URL used for the event submission flow.
  static Uri get eventsUri => Uri.parse('$baseUrl$eventsPath');
}
