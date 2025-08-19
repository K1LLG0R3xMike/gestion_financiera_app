import 'package:flutter/material.dart';
import '../styles/register_styles.dart';

class RegisterScreen extends StatefulWidget {
  final VoidCallback onRegister;
  final VoidCallback onGoToLogin;
  final bool isDarkMode;

  const RegisterScreen({
    super.key,
    required this.onRegister,
    required this.onGoToLogin,
    required this.isDarkMode,
  });

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  String fullName = '';
  String email = '';
  String password = '';
  String confirmPassword = '';
  bool showPassword = false;
  bool showConfirmPassword = false;

  bool get passwordsMatch => password == confirmPassword && confirmPassword.isNotEmpty;
  bool get passwordValid => password.length >= 8;
  bool get emailValid => RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(email);

  void handleRegister() {
    if (_formKey.currentState?.validate() ?? false) {
      widget.onRegister();
    }
  }

  @override
  Widget build(BuildContext context) {
    final dark = widget.isDarkMode;
    return Scaffold(
      backgroundColor: dark ? Colors.grey[850] : Colors.grey[50],
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            children: [
              // Icon
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: kRegisterPrimaryColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.smartphone, color: Colors.white, size: 32),
              ),
              const SizedBox(height: 16),
              // Title
              Text(
                'Crear Cuenta',
                style: registerTitleStyle(dark),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Únete a FinanceAI y transforma tu negocio',
                style: registerSubtitleStyle(dark),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              // Card
              Card(
                color: dark ? Colors.grey[800] : Colors.white,
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(
                    color: dark ? Colors.grey[700]! : Colors.grey[300]!,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        // Full Name
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Nombre completo',
                            style: registerLabelStyle(dark),
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextFormField(
                          decoration: InputDecoration(
                            hintText: 'Juan Pérez',
                            filled: true,
                            fillColor: dark ? Colors.grey[700] : Colors.grey[100],
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(
                                color: dark ? Colors.grey[600]! : Colors.grey[300]!,
                              ),
                            ),
                          ),
                          style: registerInputTextStyle(dark),
                          validator: (value) =>
                              value == null || value.isEmpty ? 'Campo requerido' : null,
                          onChanged: (value) => setState(() => fullName = value),
                        ),
                        const SizedBox(height: 16),
                        // Email
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Correo electrónico',
                            style: registerLabelStyle(dark),
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextFormField(
                          decoration: InputDecoration(
                            hintText: 'tu@email.com',
                            filled: true,
                            fillColor: dark ? Colors.grey[700] : Colors.grey[100],
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(
                                color: dark ? Colors.grey[600]! : Colors.grey[300]!,
                              ),
                            ),
                            suffixIcon: email.isNotEmpty
                                ? Icon(
                                    emailValid ? Icons.check : Icons.close,
                                    color: emailValid ? Colors.green : Colors.red,
                                    size: 20,
                                  )
                                : null,
                          ),
                          style: registerInputTextStyle(dark),
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) =>
                              value == null || !emailValid ? 'Correo inválido' : null,
                          onChanged: (value) => setState(() => email = value),
                        ),
                        const SizedBox(height: 16),
                        // Password
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Contraseña',
                            style: registerLabelStyle(dark),
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextFormField(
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
                            suffixIcon: IconButton(
                              icon: Icon(
                                showPassword ? Icons.visibility_off : Icons.visibility,
                                color: dark ? Colors.grey[400] : Colors.grey[600],
                                size: 20,
                              ),
                              onPressed: () =>
                                  setState(() => showPassword = !showPassword),
                            ),
                          ),
                          style: registerInputTextStyle(dark),
                          obscureText: !showPassword,
                          validator: (value) =>
                              value == null || value.length < 8
                                  ? 'Mínimo 8 caracteres'
                                  : null,
                          onChanged: (value) => setState(() => password = value),
                        ),
                        if (password.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(
                              passwordValid
                                  ? '✓ Contraseña válida'
                                  : '✗ Mínimo 8 caracteres',
                              style: registerValidationStyle(passwordValid),
                            ),
                          ),
                        const SizedBox(height: 16),
                        // Confirm Password
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Confirmar contraseña',
                            style: registerLabelStyle(dark),
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextFormField(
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
                            suffixIcon: IconButton(
                              icon: Icon(
                                showConfirmPassword
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: dark ? Colors.grey[400] : Colors.grey[600],
                                size: 20,
                              ),
                              onPressed: () => setState(
                                  () => showConfirmPassword = !showConfirmPassword),
                            ),
                          ),
                          style: registerInputTextStyle(dark),
                          obscureText: !showConfirmPassword,
                          validator: (value) =>
                              value != password ? 'Las contraseñas no coinciden' : null,
                          onChanged: (value) => setState(() => confirmPassword = value),
                        ),
                        if (confirmPassword.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(
                              passwordsMatch
                                  ? '✓ Las contraseñas coinciden'
                                  : '✗ Las contraseñas no coinciden',
                              style: registerValidationStyle(passwordsMatch),
                            ),
                          ),
                        const SizedBox(height: 24),
                        // Register Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: registerButtonStyle,
                            onPressed: (!passwordsMatch || 
                                    !passwordValid || 
                                    !emailValid || 
                                    fullName.isEmpty)
                                ? null
                                : handleRegister,
                            child: Text(
                              'Crear Cuenta',
                              style: registerButtonTextStyle,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        // Go to Login
                        Center(
                          child: TextButton(
                            onPressed: widget.onGoToLogin,
                            child: Text(
                              '¿Ya tienes cuenta? Inicia sesión aquí',
                              style: TextStyle(
                                color: kRegisterPrimaryColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}