import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  final VoidCallback onComplete;
  final bool isDarkMode;

  const OnboardingScreen({
    super.key,
    required this.onComplete,
    required this.isDarkMode,
  });

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int currentStep = 0;

  final List<Map<String, dynamic>> onboardingData = [
    {
      'icon': Icons.trending_up,
      'title': "Gestiona tus Finanzas",
      'description': "Controla ingresos, gastos y ganancias de tu negocio de manera simple y efectiva.",
      'color': Colors.blue,
    },
    {
      'icon': Icons.smart_toy,
      'title': "IA que te Asiste",
      'description': "Recibe recomendaciones inteligentes y predicciones para optimizar tu negocio.",
      'color': Colors.orange,
    },
    {
      'icon': Icons.pie_chart,
      'title': "Análisis Avanzados",
      'description': "Visualiza el rendimiento de tu negocio con gráficos y métricas detalladas.",
      'color': Colors.green,
    },
  ];

  void nextStep() {
    if (currentStep < onboardingData.length - 1) {
      setState(() => currentStep++);
    } else {
      widget.onComplete();
    }
  }

  void prevStep() {
    if (currentStep > 0) {
      setState(() => currentStep--);
    }
  }

  @override
  Widget build(BuildContext context) {
    final dark = widget.isDarkMode;
    final currentData = onboardingData[currentStep];

    return Scaffold(
      backgroundColor: dark ? Colors.grey[850] : Colors.grey[50],
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Center(
                  child: Card(
                    color: dark ? Colors.grey[800] : Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide(
                        color: dark ? Colors.grey[700]! : Colors.grey[300]!,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(32),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: currentData['color'],
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              currentData['icon'],
                              color: Colors.white,
                              size: 40,
                            ),
                          ),
                          SizedBox(height: 24),
                          Text(
                            currentData['title'],
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: dark ? Colors.white : Colors.grey[900],
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 12),
                          Text(
                            currentData['description'],
                            style: TextStyle(
                              fontSize: 16,
                              color: dark ? Colors.grey[300] : Colors.grey[600],
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 24),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                              onboardingData.length,
                              (index) => Container(
                                margin: EdgeInsets.symmetric(horizontal: 4),
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: index == currentStep
                                      ? Colors.orange
                                      : (dark ? Colors.grey[600] : Colors.grey[300]),
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    icon: Icon(Icons.chevron_left,
                        color: dark ? Colors.grey[300] : Colors.grey[600]),
                    label: Text(
                      'Anterior',
                      style: TextStyle(
                        color: dark ? Colors.grey[300] : Colors.grey[600],
                      ),
                    ),
                    onPressed: currentStep == 0 ? null : prevStep,
                  ),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    ),
                    icon: currentStep < onboardingData.length - 1
                        ? Icon(Icons.chevron_right)
                        : SizedBox.shrink(),
                    label: Text(
                      currentStep == onboardingData.length - 1
                          ? 'Comenzar'
                          : 'Siguiente',
                    ),
                    onPressed: nextStep,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}