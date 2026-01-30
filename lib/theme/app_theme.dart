import 'package:flutter/material.dart';

class AppTheme {
  // Primary colors from mockup
  static const Color primaryDark = Color(0xFF0D4D6B);
  static const Color primaryMedium = Color(0xFF1A7A8A);
  static const Color primaryLight = Color(0xFF4ECDC4);
  static const Color accentCyan = Color(0xFF7FE5E5);
  
  // Card and surface colors
  static const Color cardBackground = Color(0xFF2A8A9A);
  static const Color cardBackgroundLight = Color(0xFF5BC0C0);
  static const Color inputBackground = Color(0xFF6DD5D5);
  
  // Button colors
  static const Color buttonBlue = Color(0xFF3BA5B5);
  static const Color buttonRed = Color(0xFFE74C3C);
  static const Color buttonGreen = Color(0xFF2ECC71);
  
  // Text colors
  static const Color textWhite = Colors.white;
  static const Color textDark = Color(0xFF1A3A4A);
  
  // Gradient for backgrounds
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF0D5A6A),
      Color(0xFF1A8A9A),
      Color(0xFF4ECDC4),
    ],
  );
  
  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF3AA5B5),
      Color(0xFF5DCDCD),
    ],
  );

  static BoxDecoration get backgroundDecoration => const BoxDecoration(
    gradient: backgroundGradient,
  );

  static BoxDecoration get cardDecoration => BoxDecoration(
    gradient: cardGradient,
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.2),
        blurRadius: 10,
        offset: const Offset(0, 4),
      ),
    ],
  );

  static InputDecoration inputDecoration(String hint, {IconData? icon}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.white70),
      prefixIcon: icon != null ? Icon(icon, color: Colors.white70) : null,
      filled: true,
      fillColor: inputBackground.withOpacity(0.5),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(25),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
    );
  }

  static ButtonStyle primaryButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: buttonBlue,
    foregroundColor: textWhite,
    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(25),
    ),
    elevation: 3,
  );

  static ButtonStyle secondaryButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: buttonGreen,
    foregroundColor: textWhite,
    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(25),
    ),
    elevation: 3,
  );

  static ButtonStyle dangerButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: buttonRed,
    foregroundColor: textWhite,
    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(25),
    ),
    elevation: 3,
  );
}
