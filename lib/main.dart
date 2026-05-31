import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'models/user_profile.dart';
import 'screens/splash_screen.dart';

import 'utils/colors.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Session.init();
  runApp(const UrbanEdgeApp());
}

class UrbanEdgeApp extends StatelessWidget {
  const UrbanEdgeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Urban Edge | Premium Fashion Hub',
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        primaryColor: AppColors.primary,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          secondary: AppColors.accent,
        ),
        textTheme: GoogleFonts.interTextTheme(),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            elevation: 0,
            padding: const EdgeInsets.symmetric(vertical: 18),
          ),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
