class SettingsModel {
  bool vibration;
  bool sound;
  bool banner;
  bool criticalMode;

  SettingsModel({
    this.vibration = true,
    this.sound = true,
    this.banner = true,
    this.criticalMode = false,
  });

  Map<String, dynamic> toMap() => {
        "vibration": vibration,
        "sound": sound,
        "banner": banner,
        "criticalMode": criticalMode,
      };

  factory SettingsModel.fromMap(Map<String, dynamic> map) => SettingsModel(
        vibration: map["vibration"] ?? true,
        sound: map["sound"] ?? true,
        banner: map["banner"] ?? true,
        criticalMode: map["criticalMode"] ?? false,
      );
}
