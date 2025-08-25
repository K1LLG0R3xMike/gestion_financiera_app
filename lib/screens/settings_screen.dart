import 'package:flutter/material.dart';
import 'bottom_navigation.dart';

class SettingsScreen extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onToggleDarkMode;

  const SettingsScreen({
    super.key,
    required this.isDarkMode,
    required this.onToggleDarkMode,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String language = 'es';
  bool notifications = true;
  bool emailNotifications = true;
  bool pushNotifications = false;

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
                children: [
                  Icon(Icons.settings, color: Colors.orange, size: 32),
                  SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Configuración',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: dark ? Colors.white : Colors.grey[900],
                        ),
                      ),
                      Text(
                        'Personaliza tu experiencia',
                        style: TextStyle(
                          fontSize: 14,
                          color: dark ? Colors.grey[300] : Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              child: Column(
                children: [
                  // Apariencia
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
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    dark ? Icons.nightlight_round : Icons.wb_sunny,
                                    color: dark ? Colors.white : Colors.grey[900],
                                    size: 22,
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    'Apariencia',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: dark ? Colors.white : Colors.grey[900],
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Modo oscuro',
                                style: TextStyle(
                                  color: dark ? Colors.grey[200] : Colors.grey[700],
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                'Cambia entre tema claro y oscuro',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: dark ? Colors.grey[400] : Colors.grey[500],
                                ),
                              ),
                            ],
                          ),
                          Switch(
                            value: dark,
                            onChanged: (_) => widget.onToggleDarkMode(),
                            activeColor: Colors.orange,
                            inactiveThumbColor: Colors.grey[400],
                            inactiveTrackColor: Colors.grey[300],
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  // Idioma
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
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.language, color: dark ? Colors.white : Colors.grey[900], size: 22),
                              SizedBox(width: 8),
                              Text(
                                'Idioma',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: dark ? Colors.white : Colors.grey[900],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 12),
                          Text(
                            'Idioma de la aplicación',
                            style: TextStyle(
                              color: dark ? Colors.grey[200] : Colors.grey[700],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 8),
                          DropdownButtonFormField<String>(
                            value: language,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: dark ? Colors.grey[700] : Colors.grey[100],
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(
                                  color: dark ? Colors.grey[600]! : Colors.grey[300]!,
                                ),
                              ),
                            ),
                            dropdownColor: dark ? Colors.grey[800] : Colors.white,
                            items: [
                              DropdownMenuItem(value: 'es', child: Text('Español')),
                              DropdownMenuItem(value: 'en', child: Text('English')),
                              DropdownMenuItem(value: 'pt', child: Text('Português')),
                              DropdownMenuItem(value: 'fr', child: Text('Français')),
                            ],
                            onChanged: (value) => setState(() => language = value ?? 'es'),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  // Notificaciones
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
                            children: [
                              Icon(Icons.notifications, color: dark ? Colors.white : Colors.grey[900], size: 22),
                              SizedBox(width: 8),
                              Text(
                                'Notificaciones',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: dark ? Colors.white : Colors.grey[900],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 16),
                          _buildSwitchRow(
                            dark,
                            'Notificaciones generales',
                            'Recibe alertas importantes de la app',
                            notifications,
                            (val) => setState(() => notifications = val),
                          ),
                          SizedBox(height: 12),
                          _buildSwitchRow(
                            dark,
                            'Notificaciones por email',
                            'Recibe resúmenes y reportes por correo',
                            emailNotifications,
                            (val) => setState(() => emailNotifications = val),
                          ),
                          SizedBox(height: 12),
                          _buildSwitchRow(
                            dark,
                            'Notificaciones push',
                            'Alertas instantáneas en tu dispositivo',
                            pushNotifications,
                            (val) => setState(() => pushNotifications = val),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  // Seguridad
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
                            children: [
                              Icon(Icons.security, color: dark ? Colors.white : Colors.grey[900], size: 22),
                              SizedBox(width: 8),
                              Text(
                                'Seguridad',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: dark ? Colors.white : Colors.grey[900],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 16),
                          _buildOutlineButton(dark, 'Cambiar contraseña'),
                          _buildOutlineButton(dark, 'Autenticación de dos factores'),
                          _buildOutlineButton(dark, 'Dispositivos conectados'),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  // Ayuda y soporte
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
                            children: [
                              Icon(Icons.help_outline, color: dark ? Colors.white : Colors.grey[900], size: 22),
                              SizedBox(width: 8),
                              Text(
                                'Ayuda y Soporte',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: dark ? Colors.white : Colors.grey[900],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 16),
                          _buildOutlineButton(dark, 'Centro de ayuda'),
                          _buildOutlineButton(dark, 'Contactar soporte'),
                          _buildOutlineButton(dark, 'Términos y condiciones'),
                          _buildOutlineButton(dark, 'Política de privacidad'),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  // App Info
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
                          Text(
                            'FinanceAI v1.0.0',
                            style: TextStyle(
                              fontSize: 14,
                              color: dark ? Colors.grey[400] : Colors.grey[500],
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            '© 2024 FinanceAI. Todos los derechos reservados.',
                            style: TextStyle(
                              fontSize: 12,
                              color: dark ? Colors.grey[500] : Colors.grey[400],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigation(
        currentIndex: 5,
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

  Widget _buildSwitchRow(
    bool dark,
    String title,
    String subtitle,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                color: dark ? Colors.grey[200] : Colors.grey[700],
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 12,
                color: dark ? Colors.grey[400] : Colors.grey[500],
              ),
            ),
          ],
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: Colors.orange,
        ),
      ],
    );
  }

  Widget _buildOutlineButton(bool dark, String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          foregroundColor: dark ? Colors.grey[200] : Colors.grey[700],
          side: BorderSide(
            color: dark ? Colors.grey[600]! : Colors.grey[300]!,
          ),
          backgroundColor: dark ? Colors.grey[800] : Colors.white,
          padding: EdgeInsets.symmetric(vertical: 14),
        ),
        onPressed: () {},
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(text),
        ),
      ),
    );
  }
}