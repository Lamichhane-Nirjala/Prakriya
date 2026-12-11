import 'package:material_ui/material_ui.dart';
import 'package:prakriya/pages/splash_screen_pages.dart';
import 'package:prakriya/pages/login_pages.dart';

import 'theme/app_theme.dart';

class PrakriyaApp extends StatelessWidget {
  const PrakriyaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PRAKRIYA',
      theme: AppTheme.lightTheme,

      home: const SplashScreen(),

      routes: {'/login': (context) => const LoginPage()},
    );
  }
}
