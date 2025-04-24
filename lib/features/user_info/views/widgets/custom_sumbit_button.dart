import 'package:flutter/material.dart';

class CustomSubmitButton extends StatelessWidget {
  final String text; // Button text
  final VoidCallback onPressed; // Callback when pressed
  final double width; // Button width
  final double height; // Button height
  final List<Color> gradientColors; // Gradient colors

  const CustomSubmitButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.width = double.infinity,
    this.height = 60.0,
    this.gradientColors = const [
      Color(0xFFF6B645),
      Color(0xFF952D12)
    ], // Default gradient
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradientColors, // Use provided or default colors
            begin: Alignment.topLeft, // Gradient start
            end: Alignment.bottomRight, // Gradient end
          ),
          borderRadius: BorderRadius.circular(12.0), // Rounded corners
        ),
        child: Center(
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white, // Text color contrasts with gradient
              fontSize: 18.0,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
