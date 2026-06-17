import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTypography {
  static final TextTheme textTheme = TextTheme(
        displayLarge:   GoogleFonts.archivoBlack(fontSize: 48, letterSpacing: -1),
        displayMedium:  GoogleFonts.syne(fontSize: 36, fontWeight: FontWeight.w800),
        headlineLarge:  GoogleFonts.bricolageGrotesque(fontSize: 28, fontWeight: FontWeight.w800),
        headlineMedium: GoogleFonts.spaceGrotesk(fontSize: 22, fontWeight: FontWeight.w700),
        titleLarge:     GoogleFonts.spaceGrotesk(fontSize: 18, fontWeight: FontWeight.w600),
        bodyLarge:      GoogleFonts.spaceGrotesk(fontSize: 16),
        bodyMedium:     GoogleFonts.spaceGrotesk(fontSize: 14),
        labelLarge:     GoogleFonts.spaceGrotesk(fontSize: 14, fontWeight: FontWeight.w600, letterSpacing: 0.5),
      );
}
