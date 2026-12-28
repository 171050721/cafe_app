import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const bg = Color(0xFFFBFCFE);
  static const ink = Color(0xFF17233F);
  static const cobalt = Color(0xFF2B50C8);
  static const pale = Color(0xFFE4ECFA);
  static const mist = Color(0xFFC9D6F0);
}

class AppTheme {
  static ThemeData get light {
    final text = GoogleFonts.spaceGroteskTextTheme().apply(
      bodyColor: AppColors.ink,
      displayColor: AppColors.ink,
    );

    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.bg,
      colorScheme: const ColorScheme.light(
        primary: AppColors.cobalt,
        onPrimary: Colors.white,
        surface: AppColors.bg,
        onSurface: AppColors.ink,
        outline: AppColors.mist,
      ),
      textTheme: text,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.pale,
        foregroundColor: AppColors.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: GoogleFonts.spaceGrotesk(
          fontSize: 20,
          fontWeight: FontWeight.w500,
          color: AppColors.ink,
        ),
      ),
      navigationBarTheme: const NavigationBarThemeData(
        backgroundColor: AppColors.bg,
        indicatorColor: AppColors.pale,
    ),
      inputDecorationTheme: InputDecorationTheme(
        labelStyle: GoogleFonts.spaceMono(fontSize: 12, color: AppColors.ink),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.ink),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.cobalt, width: 2),
        ),
        errorBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.red, width: 2),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          textStyle: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w500),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: AppColors.cobalt),
      ),
    );
  }
}