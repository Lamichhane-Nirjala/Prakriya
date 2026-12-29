import 'package:material_ui/material_ui.dart';

import 'onboarding_pages2.dart';

class OnboardingPage1 extends StatelessWidget {
  const OnboardingPage1({super.key});

  static const Color navy = Color(0xFF12294D);
  static const Color blue = Color(0xFF1A73E8);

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
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const OnboardingPage2(),
                      ),
                    );
                  },
                  child: Text(
                    'Skip',
                    style: textTheme.labelLarge?.copyWith(color: blue),
                  ),
                ),
              ),

              const Spacer(),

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
                        colors: [Color(0xFF12294D), Color(0xFF4164C8)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(38),
                      boxShadow: [
                        BoxShadow(
                          color: navy.withOpacity(0.20),
                          blurRadius: 25,
                          offset: const Offset(0, 12),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.account_balance_outlined,
                      size: 90,
                      color: Colors.white,
                    ),
                  ),

                  Positioned(
                    top: 15,
                    right: 5,
                    child: _floatingIcon(Icons.verified_outlined),
                  ),

                  Positioned(
                    bottom: 15,
                    left: 5,
                    child: _floatingIcon(Icons.description_outlined),
                  ),
                ],
              ),

              const SizedBox(height: 45),

              // Heading
              Text(
                'Discover Government Services',
                textAlign: TextAlign.center,
                style: textTheme.headlineSmall,
              ),

              const SizedBox(height: 16),

              // Description
              Text(
                'Find important government service information '
                'in one convenient place. Access the services '
                'you need with ease.',
                textAlign: TextAlign.center,
                style: textTheme.bodyLarge,
              ),

              const Spacer(),

              // Page indicators
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _indicator(true),
                  _indicator(false),
                  _indicator(false),
                ],
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const OnboardingPage2(),
                      ),
                    );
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
                    'Next',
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

  Widget _floatingIcon(IconData icon) {
    return Container(
      height: 55,
      width: 55,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Icon(icon, color: const Color(0xFF4164C8), size: 27),
    );
  }

  Widget _indicator(bool active) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: 8,
      width: active ? 25 : 8,
      decoration: BoxDecoration(
        color: active ? const Color(0xFF1A73E8) : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}
