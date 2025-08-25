import 'package:flutter/material.dart';
import 'bottom_navigation.dart';


class IAPanelScreen extends StatelessWidget {
  final bool isDarkMode;

  const IAPanelScreen({super.key, required this.isDarkMode});

  Color getPriorityColor(String priority) {
    switch (priority) {
      case 'high':
        return Colors.red;
      case 'medium':
        return Colors.yellow[700]!;
      case 'low':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  String getPriorityLabel(String priority) {
    switch (priority) {
      case 'high':
        return 'Alta';
      case 'medium':
        return 'Media';
      case 'low':
        return 'Baja';
      default:
        return 'Normal';
    }
  }

  @override
  Widget build(BuildContext context) {
    final recommendations = [
      {
        'id': 1,
        'title': 'Optimizar inventario de Zapatillas Deportivas',
        'description': 'El stock está bajo (12 unidades). Basado en las ventas históricas, se recomienda reabastecer con 30 unidades.',
        'priority': 'high',
        'impact': 'Evitar pérdida de ventas por falta de stock'
      },
      {
        'id': 2,
        'title': 'Ajustar precio de Camiseta Básica',
        'description': 'El margen de ganancia es del 52%. Podrías reducir el precio en 5% para aumentar las ventas sin afectar significativamente la rentabilidad.',
        'priority': 'medium',
        'impact': 'Incremento estimado del 15% en ventas'
      },
      {
        'id': 3,
        'title': 'Promocionar Mochila Urbana',
        'description': 'Este producto tiene buen margen pero pocas ventas. Una campaña promocional podría aumentar su rotación.',
        'priority': 'low',
        'impact': 'Mejorar rotación de inventario'
      },
    ];

    return Scaffold(
      backgroundColor: isDarkMode ? Colors.grey[850] : Colors.grey[50],
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              decoration: BoxDecoration(
                color: isDarkMode ? Colors.grey[800] : Colors.white,
                border: Border(
                  bottom: BorderSide(
                    color: isDarkMode ? Colors.grey[700]! : Colors.grey[300]!,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Recomendaciones IA',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: isDarkMode ? Colors.white : Colors.grey[900],
                        ),
                      ),
                      Text(
                        'Insights y predicciones inteligentes',
                        style: TextStyle(
                          fontSize: 14,
                          color: isDarkMode ? Colors.grey[300] : Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                  OutlinedButton.icon(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: isDarkMode ? Colors.grey[600]! : Colors.grey[300]!),
                    ),
                    icon: const Icon(Icons.refresh, size: 16),
                    label: const Text("Actualizar"),
                  ),
                ],
              ),
            ),

            // Estado IA
            Card(
              margin: const EdgeInsets.all(16),
              color: isDarkMode ? Colors.blue[900]!.withOpacity(0.2) : Colors.blue[50],
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.blue,
                  child: const Icon(Icons.smart_toy, color: Colors.white),
                ),
                title: Text(
                  "IA Analizando tu Negocio",
                  style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
                ),
                subtitle: Text(
                  "Última actualización: hace 2 horas",
                  style: TextStyle(color: isDarkMode ? Colors.grey[300] : Colors.grey[600]),
                ),
                trailing: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text("Activo", style: TextStyle(color: Colors.white)),
                ),
              ),
            ),

            // Proyecciones
            Card(
              margin: const EdgeInsets.all(16),
              color: isDarkMode ? Colors.grey[800] : Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isDarkMode ? Colors.green[900]!.withOpacity(0.2) : Colors.green[50],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          children: [
                            Icon(Icons.trending_up, color: Colors.green[600], size: 28),
                            const SizedBox(height: 4),
                            Text("\$15,200",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 20,
                                    color: isDarkMode ? Colors.green[300] : Colors.green[800])),
                            Text("Ingresos proyectados",
                                style: TextStyle(color: isDarkMode ? Colors.green[400] : Colors.green[600])),
                            Text("+22% vs mes anterior",
                                style: TextStyle(fontSize: 12, color: isDarkMode ? Colors.grey[400] : Colors.grey[500])),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isDarkMode ? Colors.blue[900]!.withOpacity(0.2) : Colors.blue[50],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          children: [
                            Icon(Icons.bar_chart, color: Colors.blue[600], size: 28),
                            const SizedBox(height: 4),
                            Text("\$4,800",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 20,
                                    color: isDarkMode ? Colors.blue[300] : Colors.blue[800])),
                            Text("Ganancia proyectada",
                                style: TextStyle(color: isDarkMode ? Colors.blue[400] : Colors.blue[600])),
                            Text("Margen del 31.6%",
                                style: TextStyle(fontSize: 12, color: isDarkMode ? Colors.grey[400] : Colors.grey[500])),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Alertas
            Card(
              margin: const EdgeInsets.all(16),
              color: isDarkMode ? Colors.red[900]!.withOpacity(0.2) : Colors.red[50],
              child: ListTile(
                leading: Icon(Icons.warning, color: Colors.red[400]),
                title: Text("Stock crítico detectado",
                    style: TextStyle(color: isDarkMode ? Colors.red[300] : Colors.red[800])),
                subtitle: Text("3 productos con menos de 10 unidades en inventario",
                    style: TextStyle(color: isDarkMode ? Colors.red[200] : Colors.red[600])),
              ),
            ),

            // Lista de recomendaciones
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: recommendations.map((rec) {
                  return Card(
                    color: isDarkMode ? Colors.grey[800] : Colors.white,
                    margin: const EdgeInsets.only(bottom: 12),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.lightbulb, color: Colors.orange),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  rec['title'] as String,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: isDarkMode ? Colors.white : Colors.black,
                                  ),
                                ),
                              ),
                              Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: getPriorityColor(rec['priority'] as String),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                getPriorityLabel(rec['priority'] as String),
                                style: TextStyle(
                                  fontSize: 12,
                                  color: isDarkMode ? Colors.grey[300] : Colors.grey[700],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            rec['description'] as String,
                            style: TextStyle(color: isDarkMode ? Colors.grey[300] : Colors.grey[600]),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Impacto: ${rec['impact']}",
                            style: TextStyle(fontSize: 12, color: isDarkMode ? Colors.grey[400] : Colors.grey[500]),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                                child: const Text("Aplicar"),
                              ),
                              const SizedBox(width: 8),
                              OutlinedButton(
                                onPressed: () {},
                                child: const Text("Más detalles"),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigation(
        currentIndex: 2,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushReplacementNamed(context, '/dashboard');
              break;
            case 1:
              Navigator.pushReplacementNamed(context, '/business');
              break;
            case 2:
              Navigator.pushReplacementNamed(context, '/ia');
              break;
            case 3:
              Navigator.pushReplacementNamed(context, '/chat');
              break;
            case 4:
              Navigator.pushReplacementNamed(context, '/profile');
              break;
            case 5:
              Navigator.pushReplacementNamed(context, '/settings');
              break;
          }
        },
        isDarkMode: isDarkMode,
      ),
    );
  }
}
