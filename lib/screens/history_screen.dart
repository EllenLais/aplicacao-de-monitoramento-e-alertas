import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/event_provider.dart';
import '../widgets/event_tile.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final events = context.watch<EventProvider>().events;

    return Scaffold(
      appBar: AppBar(title: const Text("Histórico")),
      body: ListView.builder(
        itemCount: events.length,
        itemBuilder: (context, index) {
          return EventTile(e: events[index]);  
        },
      ),
    );
  }
}
