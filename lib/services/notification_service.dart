import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  final _plugin = FlutterLocalNotificationsPlugin();

  Future<void> initNotifications() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: android);
    await _plugin.initialize(initSettings);
  }

  Future<void> showCriticalAlert() async {
    const android = AndroidNotificationDetails(
      "critical",
      "Alertas Críticos",
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
    );

    await _plugin.show(
      1,
      "🚨 Alerta Crítico",
      "Um alerta foi disparado!",
      const NotificationDetails(android: android),
    );
  }
}
