import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final String hintText;
  final IconData prefixIcon;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final bool obscureText;
  final Widget? suffixIcon;

  const CustomTextField({
    super.key,
    required this.label,
    required this.hintText,
    required this.prefixIcon,
    required this.controller,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.suffixIcon,
  });

  static const Color navy = AppColors.darkBlue;
  static const Color blue = AppColors.primary;
  static const Color fieldColor = AppColors.paleBlue;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.endsWith('*') ? label : '$label *',
          style: textTheme.labelLarge?.copyWith(
            color: navy,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 8),

        TextField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscureText,
          style: textTheme.bodyMedium?.copyWith(color: navy),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: textTheme.bodySmall?.copyWith(
              color: Colors.grey.shade500,
            ),

            prefixIcon: Icon(prefixIcon, size: 20, color: navy),

            suffixIcon: suffixIcon,

            filled: true,
            fillColor: fieldColor,

            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppColors.border),
            ),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppColors.border),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: blue, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}
