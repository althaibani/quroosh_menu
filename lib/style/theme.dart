import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_style.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get kioskTheme => ThemeData(
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.backgroundLight,
        fontFamily: 'Cairo',
        colorScheme: const ColorScheme.light(
          primary: AppColors.primary,
          onPrimary: AppColors.backgroundLight,
          surface: AppColors.backgroundLight,
          onSurface: AppColors.textLight,
          background: AppColors.backgroundLight,
          onBackground: AppColors.textLight,
          secondary: AppColors.sectionLight,
        ),
        textTheme: TextTheme(
          displayLarge: GoogleFonts.cairo(fontSize: 32, fontWeight: FontWeight.bold, color: AppColors.textLight),
          displayMedium: GoogleFonts.cairo(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.textLight),
          headlineLarge: GoogleFonts.cairo(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textLight),
          headlineMedium: GoogleFonts.cairo(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textLight),
          bodyLarge: GoogleFonts.cairo(fontSize: 18, fontWeight: FontWeight.normal, color: AppColors.textLight),
          bodyMedium: GoogleFonts.cairo(fontSize: 16, fontWeight: FontWeight.normal, color: AppColors.textLight),
          labelLarge: GoogleFonts.cairo(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.backgroundLight,
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: AppColors.textLight),
          titleTextStyle: TextStyle(
            color: AppColors.textLight,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            fontFamily: 'Cairo',
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
            textStyle: GoogleFonts.cairo(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        cardTheme: CardTheme(
          elevation: 0,
          color: AppColors.sectionLight,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: AppColors.sectionLight,
        ),
      );

  // Original Theme - preserved for reference
  static ThemeData theme = ThemeData(
      radioTheme: RadioThemeData(
          fillColor: MaterialStateProperty
              .all(
              AppColors
                  .purpleColor)),
      scrollbarTheme: ScrollbarThemeData(
        thumbColor: MaterialStateProperty
            .all(
            AppColors.purpleColor),
        crossAxisMargin: -9,
        trackColor: MaterialStateProperty
            .all(
          AppColors.purpleColor,),
      ),
      unselectedWidgetColor: Colors
          .white,
      colorScheme: ThemeData
          .light()
          .colorScheme
          .copyWith(
        onPrimary: Colors
            .white,
        primary: AppColors.purpleColor,
      ),
      checkboxTheme: CheckboxThemeData(
        overlayColor: MaterialStateProperty
            .all(
            AppColors.purpleColor),
        side: MaterialStateBorderSide
            .resolveWith(
                (_) =>
            const BorderSide(
                width: 2,
                color: Colors
                    .white)),
        fillColor: MaterialStateProperty
            .all(
            AppColors.purpleColor2),
        checkColor: MaterialStateProperty
            .all(
            AppColors.purpleColor),
      ),
      primaryColorDark: AppColors
          .white,
      cardColor: AppColors
          .white,
      scaffoldBackgroundColor: AppColors
          .blueSky,
      fontFamily: 'Almarai',
      primaryColor: AppColors.purpleColor,
      indicatorColor: Colors
          .transparent,
      progressIndicatorTheme: const ProgressIndicatorThemeData(
          color: Colors
              .transparent,
          refreshBackgroundColor: Colors
              .transparent)
  );
}
