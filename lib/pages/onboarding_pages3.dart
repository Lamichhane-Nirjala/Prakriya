import 'package:material_ui/material_ui.dart';

class OnboardingPage3 extends StatelessWidget {
  const OnboardingPage3({super.key});

  static const Color navy = Color(0xFF12294D);
  static const Color blue = Color(0xFF2557D6);

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FD),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            children: [
              // Skip button
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, '/login');
                  },
                  child: Text(
                    'Skip',
                    style: textTheme.labelLarge?.copyWith(color: blue),
                  ),
                ),
              ),

              const Spacer(),

              // Illustration
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    height: 245,
                    width: 245,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE5EDFC),
                      borderRadius: BorderRadius.circular(45),
                    ),
                  ),

                  Container(
                    height: 170,
                    width: 170,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF12294D), Color(0xFF2557D6)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(38),
                      boxShadow: [
                        BoxShadow(
                          color: navy.withValues(alpha: 0.20),
                          blurRadius: 25,
                          offset: const Offset(0, 12),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.language_outlined,
                      size: 90,
                      color: Colors.white,
                    ),
                  ),

                  Positioned(
                    top: 15,
                    right: 5,
                    child: _floatingIcon(Icons.translate_outlined),
                  ),

                  Positioned(
                    bottom: 15,
                    left: 5,
                    child: _floatingIcon(Icons.public_outlined),
                  ),
                ],
              ),

              const SizedBox(height: 45),

              // Heading
              Text(
                'Access Services Easily',
                textAlign: TextAlign.center,
                style: textTheme.headlineSmall,
              ),

              const SizedBox(height: 16),

              // Description
              Text(
                'Explore useful government information '
                'in both Nepali and English. Access the '
                'services you need with confidence.',
                textAlign: TextAlign.center,
                style: textTheme.bodyLarge,
              ),

              const Spacer(),

              // Page indicators
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _indicator(false),
                  _indicator(false),
                  _indicator(true),
                ],
              ),

              const SizedBox(height: 30),

              // Get Started button
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, '/login');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: navy,
                    foregroundColor: Colors.white,
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: Text(
                    'Get Started',
                    style: textTheme.labelLarge?.copyWith(color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Floating decorative icons
  Widget _floatingIcon(IconData icon) {
    return Container(
      height: 55,
      width: 55,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Icon(icon, color: blue, size: 27),
    );
  }

  // Onboarding page indicator
  Widget _indicator(bool active) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: 8,
      width: active ? 25 : 8,
      decoration: BoxDecoration(
        color: active ? blue : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}
