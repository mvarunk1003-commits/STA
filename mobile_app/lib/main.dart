import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/app_provider.dart';
import 'screens/landing_screen.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final appProvider = AppProvider();
  await appProvider.init();

  runApp(
    ChangeNotifierProvider.value(
      value: appProvider,
      child: const SstpaApp(),
    ),
  );
}

class SstpaApp extends StatelessWidget {
  const SstpaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();

    return MaterialApp(
      title: 'STPA Portal',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: provider.isLoggedIn ? const HomeScreen() : const LandingScreen(),
    );
  }
}
