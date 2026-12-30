import 'package:material_ui/material_ui.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  static const Color navy = Color(0xFF12294D);
  static const Color lightBlue = Color(0xFFE8EDFA);

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 65,
          width: 65,
          decoration: BoxDecoration(
            color: navy,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: navy.withValues(alpha: 0.15),
                blurRadius: 12,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: const Icon(
            Icons.account_balance_outlined,
            color: Colors.white,
            size: 38,
          ),
        ),

        const SizedBox(height: 12),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'PRAKRIYA',
              style: textTheme.titleLarge?.copyWith(
                color: navy,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),

            const SizedBox(width: 6),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
              decoration: BoxDecoration(
                color: lightBlue,
                borderRadius: BorderRadius.circular(5),
              ),
              child: Text(
                'ID',
                style: textTheme.labelSmall?.copyWith(
                  color: navy,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 3),

        Text(
          'CONSULAR & CITIZEN PORTAL',
          style: textTheme.labelSmall?.copyWith(
            color: Colors.black54,
            letterSpacing: 1,
          ),
        ),
      ],
    );
  }
}
