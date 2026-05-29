import 'package:flutter/material.dart';
import 'main_navigation.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, dynamic>> introData = [
    {
      "title": "Bem-vindo ao AegisOrbitApp",
      "desc": "Uma plataforma avançada de microserviços projetada para monitorar a aceleração da elevação do nível do mar e mitigar riscos de inundações em áreas costeiras vulneráveis.",
      "icon": Icons.public
    },
    {
      "title": "Tecnologia de Ponta",
      "desc": "Integramos dados de altimetria de satélites espaciais (Série Jason) e sensores in-situ para fornecer análises de tendências oceânicas e alertas preditivos em tempo real.",
      "icon": Icons.satellite_alt
    },
    {
      "title": "Ação e Prevenção",
      "desc": "Acesse planos de contingência, consulte projeções de risco para a sua região até 2050 e tome decisões informadas baseadas em dados científicos robustos.",
      "icon": Icons.health_and_safety
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (value) => setState(() => _currentPage = value),
                itemCount: introData.length,
                itemBuilder: (context, index) => _buildPageContent(
                  introData[index]["title"],
                  introData[index]["desc"],
                  introData[index]["icon"],
                ),
              ),
            ),
            _buildNavigationButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildPageContent(String title, String desc, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 100, color: const Color(0xFF0277BD)),
          ),
          const SizedBox(height: 40),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFF01579B)),
          ),
          const SizedBox(height: 20),
          Text(
            desc,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, height: 1.5, color: Colors.black87),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationButtons() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextButton(
            onPressed: _currentPage == 0
                ? null
                : () => _pageController.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.ease),
            child: const Text("Voltar", style: TextStyle(fontSize: 16)),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            ),
            onPressed: () {
              if (_currentPage == introData.length - 1) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const MainNavigation()),
                );
              } else {
                _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.ease);
              }
            },
            child: Text(
              _currentPage == introData.length - 1 ? "Começar" : "Avançar",
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}