import 'package:flutter/material.dart';

class GlobalOverviewScreen extends StatelessWidget {
  const GlobalOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Visão Global", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              color: const Color(0xFF01579B),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    const Text(
                      "Elevação Média Global",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white70),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      "+ 4.0 mm/ano",
                      style: TextStyle(fontSize: 40, color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        "Aceleração crítica detectada. A média histórica (1900-2018) era de apenas 1.7 mm/ano.",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white, height: 1.4),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              "Status da Rede de Monitoramento",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF01579B)),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView(
                children: _buildStatusTiles(),
              ),
            )
          ],
        ),
      ),
    );
  }

  List<Widget> _buildStatusTiles() {
    return [
      Card(
        margin: const EdgeInsets.only(bottom: 12),
        child: ListTile(
          leading: const CircleAvatar(backgroundColor: Colors.green, child: Icon(Icons.sensors, color: Colors.white)),
          title: const Text("Marégrafo Santos-SP"),
          subtitle: const Text("Online • Telemetria in-situ"),
          trailing: const Icon(Icons.check_circle, color: Colors.green),
        ),
      ),
      Card(
        margin: const EdgeInsets.only(bottom: 12),
        child: ListTile(
          leading: const CircleAvatar(backgroundColor: Colors.blue, child: Icon(Icons.satellite_alt, color: Colors.white)),
          title: const Text("Satélite Jason-3"),
          subtitle: const Text("Operacional • Órbita LEO"),
          trailing: const Icon(Icons.check_circle, color: Colors.green),
        ),
      ),
    ];
  }
}