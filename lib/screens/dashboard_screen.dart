import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/event_provider.dart';
import '../services/sound_service.dart';
import 'history_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool systemActive = true;
  bool alarmOn = false;

  void triggerAlarm() async {
    if (!systemActive) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("O sistema está desativado!")),
      );
      return;
    }

    setState(() => alarmOn = true);

    context.read<EventProvider>().startAlarm();
    await SoundService.playAlarm();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text("🚨 Alarme Ativado"),
        content: const Text("O alarme está tocando."),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => stopAlarm(),
            child: const Text("Desativar"),
          ),
        ],
      ),
    );
  }

  void stopAlarm() async {
    setState(() => alarmOn = false);

    await SoundService.stopAlarm();
    context.read<EventProvider>().stopAlarm();

    Navigator.of(context).pop(); // fecha o diálogo
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Monitoramento"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          children: [
            // STATUS CARD
            Material(
              elevation: 3,
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: systemActive ? Colors.green[50] : Colors.red[50],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      systemActive ? "Sistema Ativado" : "Sistema Desativado",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: systemActive ? Colors.green[800] : Colors.red[800],
                      ),
                    ),
                    Switch(
                      value: systemActive,
                      activeColor: Colors.green,
                      onChanged: (v) => setState(() => systemActive = v),
                    )
                  ],
                ),
              ),
            ),

            const SizedBox(height: 40),

            // BOTÃO DE ALERTA
            GestureDetector(
              onTap: triggerAlarm,
              child: Container(
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: alarmOn ? Colors.red : Colors.blue,
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 10,
                      color: Colors.black.withOpacity(0.3),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: Text(
                  "ALERTA",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),

            ElevatedButton.icon(
              icon: const Icon(Icons.history),
              label: const Text("Histórico"),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HistoryScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
