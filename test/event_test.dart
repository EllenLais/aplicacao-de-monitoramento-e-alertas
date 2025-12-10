import 'package:flutter_application/models/event_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test("Converte evento corretamente", () {
    final event = EventModel(
      id: "123",
      startTime: DateTime(2024),
      type: "Teste",
    );

    final map = event.toMap();
    final restored = EventModel.fromMap(map);

    expect(restored.id, "123");
    expect(restored.type, "Teste");
    expect(restored.startTime.year, 2024);
    expect(restored.endTime, null); 
  });
}
