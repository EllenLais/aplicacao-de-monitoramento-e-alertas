import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/event_model.dart';
import '../services/storage_service.dart';

class EventProvider extends ChangeNotifier {
  final _storage = StorageService();
  final List<EventModel> events = [];

  String? activeAlarmId;

  Future<void> loadEvents() async {
    final raw = await _storage.loadEvents();
    events.clear();
    events.addAll(raw.map((e) => EventModel.fromMap(e)));
    notifyListeners();
  }

  void startAlarm() {
    final newEvent = EventModel(
      id: const Uuid().v4(),
      startTime: DateTime.now(),
      endTime: null,
      type: "Alarme Disparado",
    );

    activeAlarmId = newEvent.id;

    events.add(newEvent);
    _save();
  }

  void stopAlarm() {
    if (activeAlarmId != null) {
      final idx = events.indexWhere((e) => e.id == activeAlarmId);

      if (idx != -1) {
        final old = events[idx];

        events[idx] = EventModel(
          id: old.id,
          startTime: old.startTime,
          endTime: DateTime.now(),
          type: old.type,
        );
      }
    }

    events.add(EventModel(
      id: const Uuid().v4(),
      startTime: DateTime.now(),
      endTime: null,
      type: "Alarme Desativado",
    ));

    activeAlarmId = null;
    _save();
  }

  void _save() {
    _storage.saveEvents(events.map((e) => e.toMap()).toList());
    notifyListeners();
  }
}
