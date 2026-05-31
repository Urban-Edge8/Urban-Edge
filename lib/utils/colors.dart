import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF1A1A1A); // Deep Charcoal
  static const Color accent = Color(0xFFC5A059);  // Champagne Gold
  static const Color background = Color(0xFFFDFDFD);
  static const Color surface = Colors.white;
  static const Color textMain = Color(0xFF1A1A1A);
  static const Color textMuted = Color(0xFF757575);
  
  // Premium Gradients
  static const LinearGradient goldGradient = LinearGradient(
    colors: [Color(0xFFC5A059), Color(0xFFE5C78D)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
