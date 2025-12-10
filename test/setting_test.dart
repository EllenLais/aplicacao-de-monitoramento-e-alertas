import 'package:flutter_application/models/setting_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test("Conversão SettingsModel para Map", () {
    final s = SettingsModel(sound: false);
    final map = s.toMap();

    expect(map["sound"], false);
  });

  test("Carrega SettingsModel corretamente", () {
    final map = {"sound": false, "vibration": true, "banner": true, "criticalMode": false};

    final s = SettingsModel.fromMap(map);

    expect(s.sound, false);
  });
}
