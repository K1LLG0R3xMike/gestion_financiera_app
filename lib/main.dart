import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/theme_provider.dart';
import 'screens/onboarding_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/dashboard_screen.dart'; // Ensure this file exists and contains DashboardScreen
import 'screens/business_screen.dart';
import 'screens/products_screen.dart';
import 'screens/ia_panel_screen.dart';
import 'screens/chat_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/settings_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final themeNotifier = await ThemeNotifier.init();
  runApp(
    ChangeNotifierProvider(
      create: (_) => themeNotifier,
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const Color primaryLight = Color(0xFFF8F8F8); // blanco suave
  static const Color secondary = Color(0xFFFF8C42); // naranja
  static const Color darkPrimary = Color(0xFF2F2F2F); // gris oscuro

  @override
  Widget build(BuildContext context) {
    final themeNotifier = Provider.of<ThemeNotifier>(context);
    return MaterialApp(
      title: 'Gestión Financiera IA',
      debugShowCheckedModeBanner: false,
      themeMode: themeNotifier.mode,
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: primaryLight,
        appBarTheme: const AppBarTheme(
          backgroundColor: primaryLight,
          foregroundColor: Colors.black,
          elevation: 0,
        ),
        colorScheme: ColorScheme.fromSwatch().copyWith(secondary: secondary),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: darkPrimary,
        appBarTheme: const AppBarTheme(
          backgroundColor: darkPrimary,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        colorScheme: ColorScheme.fromSwatch(brightness: Brightness.dark)
            .copyWith(secondary: secondary),
      ),
      initialRoute: '/register',
      routes: {
        '/onboarding': (context) => OnboardingScreen(
          onComplete: () => Navigator.pushReplacementNamed(context, '/login'),
          isDarkMode: themeNotifier.mode == ThemeMode.dark,
        ),
        '/login': (context) => const LoginScreen(),
        '/register': (context) => RegisterScreen(
          onRegister: () => Navigator.pushReplacementNamed(context, '/onboarding'),
          onGoToLogin: () => Navigator.pushReplacementNamed(context, '/login'),
          isDarkMode: themeNotifier.mode == ThemeMode.dark,
        ),
        '/dashboard': (context) => DashboardScreen(
          isDarkMode: themeNotifier.mode == ThemeMode.dark,
        ),
        '/business': (context) => BusinessScreen(
          isDarkMode: themeNotifier.mode == ThemeMode.dark,
        ),
        '/products': (context) => ProductsScreen(
          isDarkMode: themeNotifier.mode == ThemeMode.dark,
        ),
        '/ia': (context) => IAPanelScreen(
          isDarkMode: themeNotifier.mode == ThemeMode.dark,
        ),
        '/chat': (context) => ChatScreen(
          isDarkMode: themeNotifier.mode == ThemeMode.dark,
        ),
        '/profile': (context) => ProfileScreen(
          onLogout: () => Navigator.pushReplacementNamed(context, '/login'),
          isDarkMode: themeNotifier.mode == ThemeMode.dark,
        ),
        '/settings': (context) => SettingsScreen(
          onToggleDarkMode: () => themeNotifier.toggleMode(),
          isDarkMode: themeNotifier.mode == ThemeMode.dark,
        ),
      },
    );
  }
}
