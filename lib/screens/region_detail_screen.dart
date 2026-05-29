import 'package:flutter/material.dart';
import '../models/alert_model.dart';

class RegionDetailScreen extends StatelessWidget {
  final AlertModel alert;
  const RegionDetailScreen({super.key, required this.alert});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(alert.regionName)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Projeção de Vulnerabilidade - 2050", style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 10),
            Text(alert.projection2050, style: const TextStyle(fontSize: 16)),
            const Divider(height: 40),
            Text("Detalhes Técnicos", style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 10),
            Text(alert.description, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatColumn("Taxa de Elevação", "${alert.currentRateMm} mm/ano"),
                _buildStatColumn("Risco", alert.riskLevel),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildStatColumn(String label, String value) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.grey)),
        Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      ],
    );
  }
}