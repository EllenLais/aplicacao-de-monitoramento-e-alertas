import 'package:flutter/material.dart';
import '../models/event_model.dart';

class EventTile extends StatelessWidget {
  final EventModel e;

  const EventTile({super.key, required this.e});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(e.type),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Início: ${e.startTime}"),
          if (e.endTime != null)
            Text("Fim: ${e.endTime}"),
        ],
      ),
    );
  }
}
