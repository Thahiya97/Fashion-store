import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class CustomInputField extends StatelessWidget {
  final String label;
  final String hintText;
  final IconData icon;
  final bool obscureText;
  final TextEditingController? controller;
  final VoidCallback? suffixAction;
  final IconData? suffixIcon;

  const CustomInputField({
    super.key,
    required this.label,
    required this.hintText,
    required this.icon,
    this.obscureText = false,
    this.controller,
    this.suffixAction,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: AppTheme.primary,
                letterSpacing: 1.6,
              ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: obscureText,
          style: const TextStyle(color: AppTheme.onSurface),
          decoration: InputDecoration(
            hintText: hintText,
            prefixIcon: Icon(icon, color: AppTheme.onSurfaceVariant),
            suffixIcon: suffixIcon == null
                ? null
                : InkWell(
                    onTap: suffixAction,
                    child: Icon(suffixIcon, color: AppTheme.onSurfaceVariant),
                  ),
          ),
        ),
      ],
    );
  }
}
