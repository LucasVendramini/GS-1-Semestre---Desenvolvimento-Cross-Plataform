import 'package:flutter/material.dart';

class SafetyActionScreen extends StatelessWidget {
  const SafetyActionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Prevenção e Ação", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text(
            "Diretrizes da Defesa Civil",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF01579B)),
          ),
          const SizedBox(height: 16),
          _buildSafetyCard(
            context,
            icon: Icons.maps_home_work,
            title: "Plano de Evacuação",
            desc: "Conheça as rotas de fuga oficiais para áreas altas da sua cidade em caso de alertas de submersão rápida ou ressacas severas.",
          ),
          _buildSafetyCard(
            context,
            icon: Icons.backpack,
            title: "Kit de Emergência",
            desc: "Mantenha documentos importantes em sacos plásticos, além de rádio a pilha, lanterna, baterias e água potável de fácil acesso.",
          ),
          _buildSafetyCard(
            context,
            icon: Icons.phone_in_talk,
            title: "Contatos de Socorro",
            desc: "Ligue 199 para a Defesa Civil ou 193 para o Corpo de Bombeiros em caso de elevação súbita do nível das águas.",
          ),
        ],
      ),
    );
  }

  Widget _buildSafetyCard(BuildContext context, {required IconData icon, required String title, required String desc}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: const Color(0xFF0277BD).withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, size: 30, color: const Color(0xFF0277BD)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(desc, style: TextStyle(fontSize: 14, color: Colors.grey[800], height: 1.4)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}