import 'package:flutter/material.dart';

class StatusBadge extends StatelessWidget {
  final bool active;

  const StatusBadge({super.key, required this.active});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(active ? "Ativado" : "Desativado"),
      backgroundColor: active ? Colors.green : Colors.red,
    );
  }
}
