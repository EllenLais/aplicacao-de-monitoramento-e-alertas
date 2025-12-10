import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';

class PreferencesScreen extends StatelessWidget {
  const PreferencesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Preferências")),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text("Som"),
            value: settings.settings.sound,
            onChanged: (_) => settings.toggle("sound"),
          ),
          SwitchListTile(
            title: const Text("Vibração"),
            value: settings.settings.vibration,
            onChanged: (_) => settings.toggle("vibration"),
          ),
          SwitchListTile(
            title: const Text("Banner"),
            value: settings.settings.banner,
            onChanged: (_) => settings.toggle("banner"),
          ),
          SwitchListTile(
            title: const Text("Modo Crítico"),
            subtitle: const Text("Ignora modo silencioso"),
            value: settings.settings.criticalMode,
            onChanged: (_) => settings.toggle("critical"),
          ),
        ],
      ),
    );
  }
}
