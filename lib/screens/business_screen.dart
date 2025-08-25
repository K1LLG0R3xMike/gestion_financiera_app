import 'package:flutter/material.dart';
import '../styles/business_styles.dart';
import 'bottom_navigation.dart';

class BusinessScreen extends StatefulWidget {
  final bool isDarkMode;

  const BusinessScreen({super.key, required this.isDarkMode});

  @override
  State<BusinessScreen> createState() => _BusinessScreenState();
}

class _BusinessScreenState extends State<BusinessScreen> {
  bool isEditing = false;
  Map<String, String> businessData = {
    'name': 'Mi Tienda Online',
    'type': 'ecommerce',
    'sector': 'retail',
    'startDate': '2023-01-15',
  };

  final List<Map<String, String>> businessTypes = [
    {'value': 'ecommerce', 'label': 'E-commerce'},
    {'value': 'retail', 'label': 'Retail'},
    {'value': 'services', 'label': 'Servicios'},
    {'value': 'restaurant', 'label': 'Restaurante'},
    {'value': 'consulting', 'label': 'Consultoría'},
  ];

  final List<Map<String, String>> sectors = [
    {'value': 'retail', 'label': 'Retail'},
    {'value': 'technology', 'label': 'Tecnología'},
    {'value': 'food', 'label': 'Alimentación'},
    {'value': 'fashion', 'label': 'Moda'},
    {'value': 'health', 'label': 'Salud'},
    {'value': 'education', 'label': 'Educación'},
  ];

  void handleSave() {
    setState(() {
      isEditing = false;
    });
    // Aquí iría la lógica para guardar los datos
  }

  void handleDelete() {
    // Aquí iría la lógica para eliminar el negocio
    print('Eliminar negocio');
  }

  @override
  Widget build(BuildContext context) {
    final dark = widget.isDarkMode;
    return Scaffold(
      backgroundColor: dark ? Colors.grey[850] : Colors.grey[50],
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.only(bottom: 20),
          children: [
            // Header
            Container(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              decoration: BoxDecoration(
                color: dark ? Colors.grey[800] : Colors.white,
                border: Border(
                  bottom: BorderSide(
                    color: dark ? Colors.grey[700]! : Colors.grey[300]!,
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
                        'Mi Negocio',
                        style: businessTitleStyle(dark),
                      ),
                      Text(
                        'Gestiona la información de tu negocio',
                        style: businessSubtitleStyle(dark),
                      ),
                    ],
                  ),
                  Icon(Icons.business, color: kBusinessPrimaryColor, size: 32),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              child: Column(
                children: [
                  // Business Info Card
                  Card(
                    color: dark ? Colors.grey[800] : Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide(
                        color: dark ? Colors.grey[700]! : Colors.grey[300]!,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Información del Negocio',
                                style: businessCardTitleStyle(dark),
                              ),
                              if (!isEditing)
                                OutlinedButton.icon(
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: dark ? Colors.grey[200] : Colors.grey[700],
                                    side: BorderSide(
                                      color: dark ? Colors.grey[600]! : Colors.grey[300]!,
                                    ),
                                    backgroundColor: dark ? Colors.grey[800] : Colors.white,
                                  ),
                                  icon: Icon(Icons.edit, size: 18),
                                  label: Text('Editar'),
                                  onPressed: () => setState(() => isEditing = true),
                                ),
                            ],
                          ),
                          SizedBox(height: 16),
                          _buildTextField(
                            dark,
                            'Nombre del negocio',
                            businessData['name'] ?? '',
                            (val) => setState(() => businessData['name'] = val),
                            enabled: isEditing,
                          ),
                          SizedBox(height: 12),
                          _buildDropdown(
                            dark,
                            'Tipo de negocio',
                            businessData['type'] ?? '',
                            businessTypes,
                            (val) => setState(() => businessData['type'] = val!),
                            enabled: isEditing,
                          ),
                          SizedBox(height: 12),
                          _buildDropdown(
                            dark,
                            'Sector',
                            businessData['sector'] ?? '',
                            sectors,
                            (val) => setState(() => businessData['sector'] = val!),
                            enabled: isEditing,
                          ),
                          SizedBox(height: 12),
                          _buildDateField(
                            context,
                            dark,
                            'Fecha de inicio',
                            businessData['startDate'] ?? '',
                            (val) => setState(() => businessData['startDate'] = val),
                            enabled: isEditing,
                          ),
                          if (isEditing)
                            Padding(
                              padding: EdgeInsets.only(top: 16),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: ElevatedButton.icon(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.orange,
                                        foregroundColor: Colors.white,
                                      ),
                                      icon: Icon(Icons.save, size: 18),
                                      label: Text('Guardar Cambios'),
                                      onPressed: handleSave,
                                    ),
                                  ),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: OutlinedButton(
                                      style: OutlinedButton.styleFrom(
                                        foregroundColor: dark ? Colors.grey[200] : Colors.grey[700],
                                        side: BorderSide(
                                          color: dark ? Colors.grey[600]! : Colors.grey[300]!,
                                        ),
                                        backgroundColor: dark ? Colors.grey[800] : Colors.white,
                                      ),
                                      child: Text('Cancelar'),
                                      onPressed: () => setState(() => isEditing = false),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          if (!isEditing)
                            Padding(
                              padding: EdgeInsets.only(top: 16),
                              child: ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red,
                                  foregroundColor: Colors.white,
                                ),
                                icon: Icon(Icons.delete, size: 18),
                                label: Text('Eliminar Negocio'),
                                onPressed: handleDelete,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 24),
                  // Business Stats
                  Row(
                    children: [
                      Expanded(
                        child: Card(
                          color: dark ? Colors.grey[800] : Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                            side: BorderSide(
                              color: dark ? Colors.grey[700]! : Colors.grey[300]!,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(16),
                            child: Column(
                              children: [
                                Text(
                                  '2.5',
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: dark ? Colors.white : Colors.grey[900],
                                  ),
                                ),
                                Text(
                                  'Años activo',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: dark ? Colors.grey[400] : Colors.grey[500],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Card(
                          color: dark ? Colors.grey[800] : Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                            side: BorderSide(
                              color: dark ? Colors.grey[700]! : Colors.grey[300]!,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(16),
                            child: Column(
                              children: [
                                Text(
                                  '\$125K',
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: dark ? Colors.white : Colors.grey[900],
                                  ),
                                ),
                                Text(
                                  'Ingresos totales',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: dark ? Colors.grey[400] : Colors.grey[500],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigation(
        currentIndex: 1,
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
        isDarkMode: dark,
      ),
    );
  }

  Widget _buildTextField(
    bool dark,
    String label,
    String value,
    ValueChanged<String> onChanged, {
    bool enabled = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: businessLabelStyle(dark),
        ),
        SizedBox(height: 4),
        TextField(
          enabled: enabled,
          controller: TextEditingController(text: value),
          onChanged: onChanged,
          style: TextStyle(
            color: dark ? Colors.white : Colors.black,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: enabled
                ? (dark ? Colors.grey[700] : Colors.grey[100])
                : (dark ? Colors.grey[800] : Colors.grey[100]),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: dark ? Colors.grey[600]! : Colors.grey[300]!,
              ),
            ),
          ),
            ),
          ],
      );
    }
  }

  Widget _buildDropdown(
    bool dark,
    String label,
    String value,
    List<Map<String, String>> items,
    ValueChanged<String?> onChanged, {
    bool enabled = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: businessLabelStyle(dark),
        ),
        SizedBox(height: 4),
        DropdownButtonFormField<String>(
          value: value,
          decoration: InputDecoration(
            filled: true,
            fillColor: enabled
                ? (dark ? Colors.grey[700] : Colors.grey[100])
                : (dark ? Colors.grey[800] : Colors.grey[100]),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: dark ? Colors.grey[600]! : Colors.grey[300]!,
              ),
            ),
          ),
          dropdownColor: dark ? Colors.grey[800] : Colors.white,
          items: items
              .map((item) => DropdownMenuItem(
                    value: item['value'],
                    child: Text(item['label'] ?? ''),
                  ))
              .toList(),
          onChanged: enabled ? onChanged : null,
        ),
      ],
    );
  }
  Widget _buildDateField(
    BuildContext context,
    bool dark,
    String label,
    String value,
    ValueChanged<String> onChanged, {
    bool enabled = false,
  }) 
  
  {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: businessLabelStyle(dark),
        ),
        SizedBox(height: 4),
        GestureDetector(
          onTap: enabled
              ? () async {
                  DateTime? picked = await showDatePicker(
                    context: context,
                    initialDate: DateTime.tryParse(value) ?? DateTime.now(),
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2100),
                  );
                  if (picked != null) {
                    onChanged(picked.toIso8601String().substring(0, 10));
                  }
                }
              : null,
          child: AbsorbPointer(
            absorbing: !enabled,
            child: TextField(
              enabled: enabled,
              controller: TextEditingController(text: value),
              style: TextStyle(
                color: dark ? Colors.white : Colors.black,
              ),
              decoration: InputDecoration(
                filled: true,
                fillColor: enabled
                    ? (dark ? Colors.grey[700] : Colors.grey[100])
                    : (dark ? Colors.grey[800] : Colors.grey[100]),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                    color: dark ? Colors.grey[600]! : Colors.grey[300]!,
                  ),
                ),
                suffixIcon: Icon(Icons.calendar_today, color: dark ? Colors.white : Colors.grey[700]),
              ),
              readOnly: true,
            ),
          ),
        ),
      ],
    );
  }