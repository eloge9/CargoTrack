import 'package:cargo_track/constante/app_colors.dart';
import 'package:cargo_track/constante/app_fonts.dart';
import 'package:cargo_track/screens/splash_screan.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Montserrat pour le texte courant
        fontFamily: AppFonts.texte,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          secondary: AppColors.secondary,
          surface: AppColors.background,
        ),
        scaffoldBackgroundColor: AppColors.background,
        // Poppins pour les titres
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontFamily: AppFonts.titre),
          displayMedium: TextStyle(fontFamily: AppFonts.titre),
          displaySmall: TextStyle(fontFamily: AppFonts.titre),
          headlineLarge: TextStyle(fontFamily: AppFonts.titre),
          headlineMedium: TextStyle(fontFamily: AppFonts.titre),
          headlineSmall: TextStyle(fontFamily: AppFonts.titre),
          titleLarge: TextStyle(fontFamily: AppFonts.titre),
          titleMedium: TextStyle(fontFamily: AppFonts.titre),
          titleSmall: TextStyle(fontFamily: AppFonts.titre),
        ),
        appBarTheme: const AppBarTheme(
          titleTextStyle: TextStyle(
            fontFamily: AppFonts.titre,
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.textDark,
          ),
        ),
      ),
      home: const SplashScrean(),
    );
  }
}
