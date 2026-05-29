import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/alert_model.dart';
import 'region_detail_screen.dart';

class AlertListScreen extends StatefulWidget {
  const AlertListScreen({super.key});

  @override
  State<AlertListScreen> createState() => _AlertListScreenState();
}

class _AlertListScreenState extends State<AlertListScreen> {
  String _filter = "Todos";

  @override
  Widget build(BuildContext context) {
    List<AlertModel> filteredAlerts = mockAlerts.where((alert) {
      if (_filter == "Todos") return true;
      return alert.riskLevel == _filter;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Alertas Ambientais", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            child: SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: "Todos", label: Text("Todos")),
                ButtonSegment(value: "Crítico", label: Text("Críticos")),
                ButtonSegment(value: "Alto", label: Text("Altos")),
              ],
              selected: {_filter},
              onSelectionChanged: (Set<String> newSelection) {
                setState(() => _filter = newSelection.first);
              },
              style: SegmentedButton.styleFrom(
                selectedBackgroundColor: const Color(0xFF0277BD),
                selectedForegroundColor: Colors.white,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filteredAlerts.length,
              itemBuilder: (context, index) {
                final alert = filteredAlerts[index];
                final isCritical = alert.riskLevel == 'Crítico';
                
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => RegionDetailScreen(alert: alert)),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: isCritical ? Colors.red.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.warning_rounded,
                              color: isCritical ? Colors.red : Colors.orange,
                              size: 28,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(alert.regionName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                const SizedBox(height: 4),
                                Text(
                                  "Elevação: ${alert.currentRateMm} mm/ano",
                                  style: TextStyle(color: Colors.grey[700], fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right, color: Colors.grey),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}