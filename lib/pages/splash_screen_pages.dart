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

  Future<void> goToOnboarding() async {
    await Future.delayed(const Duration(seconds: 4));

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const OnboardingPage1()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FE),
      body: Stack(
        children: [
          Positioned(
            top: -100,
            right: -80,
            child: Container(
              height: 250,
              width: 250,
              decoration: BoxDecoration(
                color: const Color(0xFF4164C8).withOpacity(0.07),
                shape: BoxShape.circle,
              ),
            ),
          ),

          Positioned(
            bottom: -120,
            left: -90,
            child: Container(
              height: 280,
              width: 280,
              decoration: BoxDecoration(
                color: const Color(0xFF12294D).withOpacity(0.05),
                shape: BoxShape.circle,
              ),
            ),
          ),

          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // App logo
                Container(
                  height: 115,
                  width: 115,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF12294D), Color(0xFF4164C8)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(32),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF12294D).withOpacity(0.22),
                        blurRadius: 25,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.account_balance_outlined,
                    color: Colors.white,
                    size: 62,
                  ),
                ),

                const SizedBox(height: 32),

                const Text(
                  'PRAKRIYA',
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 4,
                    color: Color(0xFF12294D),
                  ),
                ),

                const SizedBox(height: 10),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE9EEFC),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'GOVERNMENT SERVICE PORTAL',
                    style: TextStyle(
                      fontSize: 10,
                      letterSpacing: 1.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF4164C8),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Government services,',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF12294D),
                  ),
                ),

                const SizedBox(height: 5),

                const Text(
                  'made simpler for everyone.',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF4164C8),
                  ),
                ),

                const SizedBox(height: 65),

                // Loading indicator
                const SizedBox(
                  height: 28,
                  width: 28,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    color: Color(0xFF4164C8),
                  ),
                ),

                const SizedBox(height: 18),

                const Text(
                  'Preparing your experience...',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.black45,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),

          const Positioned(
            bottom: 35,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                'ONE PLATFORM. SIMPLER SERVICES.',
                style: TextStyle(
                  fontSize: 10,
                  letterSpacing: 1.8,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF8994AA),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
