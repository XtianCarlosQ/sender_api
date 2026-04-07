import 'package:flutter/foundation.dart';

import 'sender_api_client.dart';
import 'sender_models.dart';

/// Coordinates form state, validation, presets, and request submission.
class SenderController extends ChangeNotifier {
  /// Creates the controller with the API client used for submissions.
  SenderController({required SenderApiClient apiClient}) : _apiClient = apiClient;

  final SenderApiClient _apiClient;

  // The app starts with the exact payload you asked for so pressing the button
  // immediately sends the default alarm signal without extra edits.
  String _eventType = 'slot_available';
  String _message = 'Cupo disponible';
  AlarmType _alarmType = AlarmType.soft;
  bool _isLoading = false;
  SenderResponse? _latestResponse;
  String? _validationMessage;
  bool _isAdvancedEditorVisible = false;

  /// Current event type written in the form.
  String get eventType => _eventType;

  /// Current message written in the form.
  String get message => _message;

  /// Current alarm level selected in the form.
  AlarmType get alarmType => _alarmType;

  /// Indicates whether a request is in progress.
  bool get isLoading => _isLoading;

  /// Last backend response shown in the response panel.
  SenderResponse? get latestResponse => _latestResponse;

  /// Latest validation error detected before sending.
  String? get validationMessage => _validationMessage;

  /// Indicates whether the optional advanced editor is visible.
  bool get isAdvancedEditorVisible => _isAdvancedEditorVisible;

  /// Updates the event type field and clears previous validation errors.
  void updateEventType(String value) {
    _eventType = value;
    _clearValidation();
  }

  /// Updates the message field and clears previous validation errors.
  void updateMessage(String value) {
    _message = value;
    _clearValidation();
  }

  /// Updates the alarm type selection.
  void updateAlarmType(AlarmType value) {
    _alarmType = value;
    notifyListeners();
  }

  /// Applies the urgent preset while keeping the payload easy to understand.
  void applyUrgentPreset() {
    _eventType = 'slot_available';
    _alarmType = AlarmType.urgent;
    _message = 'Cupo disponible';
    _clearValidation(notify: false);
    notifyListeners();
  }

  /// Applies the soft preset and restores the default learning payload.
  void applySoftPreset() {
    _eventType = 'slot_available';
    _alarmType = AlarmType.soft;
    _message = 'Cupo disponible';
    _clearValidation(notify: false);
    notifyListeners();
  }

  /// Shows or hides the advanced payload editor.
  void toggleAdvancedEditor() {
    _isAdvancedEditorVisible = !_isAdvancedEditorVisible;
    notifyListeners();
  }

  /// Validates the current payload and sends it to the backend when valid.
  Future<void> sendEvent() async {
    // We validate first so the network layer only receives complete payloads.
    final String? validationError = _validate();
    if (validationError != null) {
      // We surface the validation problem directly in the form.
      _validationMessage = validationError;
      // If validation fails, we clear the previous response to avoid stale data.
      _latestResponse = null;
      // We notify the widgets so they can redraw the validation state.
      notifyListeners();
      return;
    }

    // Once the form is valid, we clear any previous validation message.
    _validationMessage = null;
    // The loading flag disables the button and updates the response panel.
    _isLoading = true;
    // This redraw shows the spinner immediately.
    notifyListeners();

    // The controller creates the domain payload from the current form fields.
    final SenderPayload payload = SenderPayload(
      eventType: _eventType.trim(),
      message: _message.trim(),
      alarmType: _alarmType,
    );

    // The HTTP client performs the real request and returns a normalized result.
    _latestResponse = await _apiClient.sendEvent(payload);
    // The request finished, so we can unlock the UI.
    _isLoading = false;
    // This redraw paints the new body, status code, or transport error.
    notifyListeners();
  }

  /// Checks that the required payload fields are ready to be serialized.
  String? _validate() {
    if (_eventType.trim().isEmpty) {
      return 'El campo event_type es obligatorio.';
    }
    if (_message.trim().isEmpty) {
      return 'El campo message es obligatorio.';
    }
    return null;
  }

  /// Clears any previous validation error and optionally refreshes the UI.
  void _clearValidation({bool notify = true}) {
    if (_validationMessage == null) {
      return;
    }
    _validationMessage = null;
    if (notify) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _apiClient.close();
    super.dispose();
  }
}
