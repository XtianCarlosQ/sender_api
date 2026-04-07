/// Enumerates the alarm levels supported by alarma-api.
enum AlarmType {
  soft,
  urgent;

  /// Returns the exact API string expected by the backend.
  String get apiValue {
    switch (this) {
      case AlarmType.soft:
        return 'soft';
      case AlarmType.urgent:
        return 'urgent';
    }
  }

  /// Returns a user-friendly label for controls and summaries.
  String get label {
    switch (this) {
      case AlarmType.soft:
        return 'Suave';
      case AlarmType.urgent:
        return 'Urgente';
    }
  }
}

/// Represents the payload sent to the alarma-api event endpoint.
class SenderPayload {
  /// Creates a payload with the user-provided event details.
  const SenderPayload({
    required this.eventType,
    required this.message,
    required this.alarmType,
  });

  /// Event identifier consumed by the backend.
  final String eventType;

  /// Human-readable message associated with the event.
  final String message;

  /// Alarm severity selected by the operator.
  final AlarmType alarmType;

  /// Serializes the payload using the backend contract keys.
  Map<String, String> toJson() {
    return <String, String>{
      'event_type': eventType,
      'message': message,
      'alarm_type': alarmType.apiValue,
    };
  }
}

/// Stores the latest response or failure returned by the backend.
class SenderResponse {
  /// Creates a response snapshot for the UI state.
  const SenderResponse({this.statusCode, this.body = '', this.errorMessage});

  /// HTTP status code, when a server response exists.
  final int? statusCode;

  /// Raw response body shown to the operator.
  final String body;

  /// Human-readable error captured before a response was received.
  final String? errorMessage;

  /// Indicates whether the last request failed before reaching the backend.
  bool get hasError => errorMessage != null && errorMessage!.isNotEmpty;

  /// Helps the UI explain that the failure happened in the browser security layer.
  bool get isCorsError {
    return (errorMessage ?? '').toLowerCase().contains('cors');
  }

  /// Helps the UI show a more precise note when the local web bridge is absent.
  bool get isWebBridgeError {
    return (errorMessage ?? '').toLowerCase().contains('puente local web');
  }
}
