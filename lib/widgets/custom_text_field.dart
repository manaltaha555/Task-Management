import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final Widget? suffixIcon;
  final bool obscure;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final bool ignorePointers;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.hint,
    required this.icon,
    this.suffixIcon,
    this.obscure = false,
    this.ignorePointers = false,
    this.validator,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return TextFormField(
      controller: controller,
      ignorePointers: ignorePointers,
      obscureText: obscure,
      keyboardType: keyboardType,
      validator: validator,
      cursorColor: scheme.primary,
      style: TextStyle(fontFamily: 'Poppins', fontSize: 16),
      decoration: InputDecoration(
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Icon(icon, color: scheme.onSurfaceVariant),
        ),
        suffixIcon: suffixIcon,
        hintText: hint,
        filled: true,
      ),
    );
  }
}
