import 'package:material_ui/material_ui.dart';
import 'package:prakriya/pages/onboarding_pages1.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    goToOnboarding();
  }

  void goToOnboarding() async {
    await Future.delayed(const Duration(seconds: 5));

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const OnboardingPage1()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FD),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                color: const Color(0xFF12294D),
                borderRadius: BorderRadius.circular(25),
              ),
              child: const Icon(
                Icons.account_balance_outlined,
                color: Colors.white,
                size: 55,
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'PRAKRIYA',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                letterSpacing: 3,
                color: Color(0xFF12294D),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'GOVERNMENT SERVICE PORTAL',
              style: TextStyle(
                fontSize: 12,
                letterSpacing: 2,
                color: Color(0xFF4164C8),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 15),
            const Text(
              'Government services, made simpler.',
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),
            const SizedBox(height: 45),
            const SizedBox(
              height: 25,
              width: 25,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: Color(0xFF4164C8),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
