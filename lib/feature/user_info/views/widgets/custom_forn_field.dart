import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  final TextEditingController? controller; // Optional controller
  final String? labelText; // Label for the field
  final String? hintText; // Hint text
  final String? errorText;
  final String? Function(String?)? validator; // Custom validator function
  final TextInputType? keyboardType; // Keyboard type (e.g., text, number)
  final bool obscureText; // For password fields
  final IconData? prefixIcon; // Optional icon before the text
  final int? maxLines; // Number of lines (e.g., for multiline input)

  const CustomTextFormField({
    Key? key,
    this.controller,
    this.errorText,
    this.labelText,
    this.hintText,
    this.validator,
    this.keyboardType,
    this.obscureText = false,
    this.prefixIcon,
    this.maxLines = 1,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        maxLines: maxLines,
        cursorColor: Colors.white,
        style: TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: labelText,
          hintText: hintText,
          errorBorder:
              OutlineInputBorder(borderSide: BorderSide(color: Colors.red)),
          labelStyle: const TextStyle(color: Colors.white70),
          floatingLabelStyle: TextStyle(color: Colors.orange[700]),

          border: const OutlineInputBorder(
              borderSide: BorderSide(color: Colors.white12)),
          focusedBorder: const OutlineInputBorder(
              borderSide:
                  BorderSide(color: Colors.orange)), // Default border style

          prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
        ),
        validator: validator ??
            (value) {
              // Default validator: checks if empty
              if (value == null || value.isEmpty) {
                return errorText ?? 'This field cannot be empty';
              }
              return null;
            },
      ),
    );
  }
}
