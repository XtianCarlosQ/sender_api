import 'package:flutter_test/flutter_test.dart';

import 'package:sender_api/features/sender/sender_api_client.dart';
import 'package:sender_api/features/sender/sender_controller.dart';
import 'package:sender_api/features/sender/sender_models.dart';

/// Simple fake client used to test controller flows without real HTTP calls.
class FakeSenderApiClient extends SenderApiClient {
  /// Creates the fake with a predefined response.
  FakeSenderApiClient(this.result);

  final SenderResponse result;

  @override
  Future<SenderResponse> sendEvent(SenderPayload payload) async {
    return result;
  }

  @override
  void close() {}
}

void main() {
  group('SenderController', () {
    test('applies urgent preset and sets urgent alarm type', () {
      final SenderController controller = SenderController(
        apiClient: FakeSenderApiClient(const SenderResponse(statusCode: 200)),
      );

      controller.applyUrgentPreset();

      expect(controller.alarmType, AlarmType.urgent);
      expect(controller.eventType, 'manual_trigger');
      expect(controller.message, isNotEmpty);
    });

    test('blocks submission when required fields are missing', () async {
      final SenderController controller = SenderController(
        apiClient: FakeSenderApiClient(const SenderResponse(statusCode: 200)),
      );

      controller.updateEventType('');
      controller.updateMessage('');
      await controller.sendEvent();

      expect(controller.validationMessage, isNotNull);
      expect(controller.latestResponse, isNull);
    });

    test('stores the latest response after a successful send', () async {
      final SenderController controller = SenderController(
        apiClient: FakeSenderApiClient(
          const SenderResponse(statusCode: 202, body: '{"ok":true}'),
        ),
      );

      controller.updateEventType('manual_trigger');
      controller.updateMessage('Prueba automatizada');
      await controller.sendEvent();

      expect(controller.validationMessage, isNull);
      expect(controller.latestResponse?.statusCode, 202);
      expect(controller.latestResponse?.body, '{"ok":true}');
      expect(controller.isLoading, isFalse);
    });
  });
}
