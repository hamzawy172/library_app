import 'package:flutter/material.dart';

class Customfield extends StatelessWidget {
  Customfield({
    super.key,
    required this.controller,
    required this.prefixIcon,
    this.obscure = false,
    this.suffixIconc,
    required this.label,
    this.validator,
  });
  final String label;
  final IconData prefixIcon;
  final IconData? suffixIconc;
  final bool obscure;
  final String? Function(String?)? validator;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        label: Text(label),
        prefixIcon: Icon(prefixIcon),
        suffixIcon: Icon(suffixIconc),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}
