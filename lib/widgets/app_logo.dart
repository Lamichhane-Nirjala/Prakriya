import 'package:material_ui/material_ui.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF12294D);

    return Column(
      children: [
        Container(
          height: 58,
          width: 58,
          decoration: BoxDecoration(
            color: navy,
            borderRadius: BorderRadius.circular(9),
          ),
          child: const Icon(
            Icons.account_balance_outlined,
            color: Colors.white,
            size: 35,
          ),
        ),

        const SizedBox(height: 10),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'PRAKRIYA',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
                color: navy,
              ),
            ),
            const SizedBox(width: 5),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
              decoration: BoxDecoration(
                color: const Color(0xFFE8EDFA),
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text(
                'ID',
                style: TextStyle(fontSize: 9, color: navy),
              ),
            ),
          ],
        ),

        const Text(
          'CONSULAR & CITIZEN PORTAL',
          style: TextStyle(
            fontSize: 9,
            letterSpacing: 1,
            color: Colors.black54,
          ),
        ),
      ],
    );
  }
}
