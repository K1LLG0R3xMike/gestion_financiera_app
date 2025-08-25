import 'package:flutter/material.dart';
import 'bottom_navigation.dart';

class ProfileScreen extends StatefulWidget {
  final VoidCallback onLogout;
  final bool isDarkMode;

  const ProfileScreen({
    super.key,
    required this.onLogout,
    required this.isDarkMode,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isEditing = false;
  Map<String, String> profileData = {
    'name': 'Juan Pérez',
    'email': 'juan.perez@email.com',
    'phone': '+1 234 567 8900',
    'business': 'Mi Tienda Online',
  };

  final TextEditingController currentPasswordController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  void handleSave() {
    setState(() {
      isEditing = false;
    });
    // Aquí iría la lógica para guardar los datos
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Mi Perfil',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: dark ? Colors.white : Colors.grey[900],
                    ),
                  ),
                  Text(
                    'Gestiona tu información personal',
                    style: TextStyle(
                      fontSize: 14,
                      color: dark ? Colors.grey[300] : Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              child: Column(
                children: [
                  // Profile Picture
                  Card(
                    color: dark ? Colors.grey[800] : Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide(
                        color: dark ? Colors.grey[700]! : Colors.grey[300]!,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Column(
                        children: [
                          Stack(
                            alignment: Alignment.bottomRight,
                            children: [
                              CircleAvatar(
                                radius: 48,
                                backgroundColor: Colors.orange,
                                child: Text(
                                  'JP',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                // backgroundImage: NetworkImage('URL de la imagen'),
                              ),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: Material(
                                  color: Colors.orange,
                                  shape: CircleBorder(),
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(24),
                                    onTap: () {},
                                    child: Padding(
                                      padding: EdgeInsets.all(8),
                                      child: Icon(Icons.camera_alt, color: Colors.white, size: 20),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 12),
                          Text(
                            profileData['name'] ?? '',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: dark ? Colors.white : Colors.grey[900],
                            ),
                          ),
                          Text(
                            profileData['business'] ?? '',
                            style: TextStyle(
                              fontSize: 14,
                              color: dark ? Colors.grey[400] : Colors.grey[500],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  // Profile Information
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
                                'Información Personal',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: dark ? Colors.white : Colors.grey[900],
                                  fontSize: 16,
                                ),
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
                            'Nombre completo',
                            profileData['name'] ?? '',
                            (val) => setState(() => profileData['name'] = val),
                            enabled: isEditing,
                          ),
                          SizedBox(height: 12),
                          _buildTextField(
                            dark,
                            'Correo electrónico',
                            profileData['email'] ?? '',
                            (val) => setState(() => profileData['email'] = val),
                            enabled: isEditing,
                            keyboardType: TextInputType.emailAddress,
                          ),
                          SizedBox(height: 12),
                          _buildTextField(
                            dark,
                            'Teléfono',
                            profileData['phone'] ?? '',
                            (val) => setState(() => profileData['phone'] = val),
                            enabled: isEditing,
                            keyboardType: TextInputType.phone,
                          ),
                          SizedBox(height: 12),
                          _buildTextField(
                            dark,
                            'Negocio',
                            profileData['business'] ?? '',
                            (val) => setState(() => profileData['business'] = val),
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
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  // Change Password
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
                          Text(
                            'Cambiar Contraseña',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: dark ? Colors.white : Colors.grey[900],
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 16),
                          _buildPasswordField(
                            dark,
                            'Contraseña actual',
                            currentPasswordController,
                          ),
                          SizedBox(height: 12),
                          _buildPasswordField(
                            dark,
                            'Nueva contraseña',
                            newPasswordController,
                          ),
                          SizedBox(height: 12),
                          _buildPasswordField(
                            dark,
                            'Confirmar nueva contraseña',
                            confirmPasswordController,
                          ),
                          SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                                foregroundColor: Colors.white,
                              ),
                              onPressed: () {},
                              child: Text('Actualizar Contraseña'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  // Logout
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
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                          ),
                          icon: Icon(Icons.logout, size: 18),
                          label: Text('Cerrar Sesión'),
                          onPressed: widget.onLogout,
                        ),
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
        currentIndex: 4,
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
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: dark ? Colors.grey[200] : Colors.grey[700],
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 4),
        TextField(
          enabled: enabled,
          controller: TextEditingController(text: value),
          onChanged: onChanged,
          keyboardType: keyboardType,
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

  Widget _buildPasswordField(
    bool dark,
    String label,
    TextEditingController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: dark ? Colors.grey[200] : Colors.grey[700],
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 4),
        TextField(
          controller: controller,
          obscureText: true,
          style: TextStyle(
            color: dark ? Colors.white : Colors.black,
          ),
          decoration: InputDecoration(
            hintText: '••••••••',
            filled: true,
            fillColor: dark ? Colors.grey[700] : Colors.grey[100],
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