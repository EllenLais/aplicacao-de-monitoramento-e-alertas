class EventModel {
  final String id;
  final DateTime startTime;
  final DateTime? endTime;
  final String type;

  EventModel({
    required this.id,
    required this.startTime,
    this.endTime,
    required this.type,
  });

  Map<String, dynamic> toMap() => {
        "id": id,
        "startTime": startTime.toIso8601String(),
        "endTime": endTime?.toIso8601String(),
        "type": type,
      };

  factory EventModel.fromMap(Map<String, dynamic> map) => EventModel(
        id: map["id"],
        startTime: DateTime.parse(map["startTime"]),
        endTime: map["endTime"] != null ? DateTime.parse(map["endTime"]) : null,
        type: map["type"],
      );
}
