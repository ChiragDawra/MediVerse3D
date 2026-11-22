import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// MediVerse design tokens (docs/IMPLEMENTATION_PLAN.md §2.7).
abstract final class MV {
  static const bg = Color(0xFF0B1013);
  static const surface = Color(0xFF121A20);
  static const surface2 = Color(0xFF18232B);
  static const line = Color(0x1AFFFFFF);
  static const text = Color(0xFFE6EDF0);
  static const muted = Color(0xFF9FB0B8);
  static const current = Color(0xFF2DD4BF);
  static const past = Color(0xFF7C8DB5);
  static const amber = Color(0xFFF5B041);
  static const liver = Color(0xFFE59A73);
  static const heart = Color(0xFFF07C8C);
  static const body = Color(0xFF8AB4F8);
  static const radius = 16.0;
}

ThemeData buildTheme() {
  final base = ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: MV.current,
      brightness: Brightness.dark,
      surface: MV.surface,
    ),
    scaffoldBackgroundColor: MV.bg,
  );
  return base.copyWith(
    textTheme: GoogleFonts.interTextTheme(base.textTheme).apply(
      bodyColor: MV.text,
      displayColor: MV.text,
    ),
    cardTheme: const CardThemeData(
      color: MV.surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(MV.radius)),
        side: BorderSide(color: MV.line),
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: MV.bg,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: MV.surface,
      indicatorColor: MV.current.withValues(alpha: 0.18),
      labelTextStyle: WidgetStatePropertyAll(
        GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500),
      ),
    ),
    chipTheme: base.chipTheme.copyWith(
      backgroundColor: MV.surface2,
      side: const BorderSide(color: MV.line),
      shape: const StadiumBorder(),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: MV.surface,
      showDragHandle: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
    ),
    dividerColor: MV.line,
    inputDecorationTheme: const InputDecorationTheme(
      filled: true,
      fillColor: MV.surface2,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        borderSide: BorderSide.none,
      ),
    ),
  );
}

/// Small rounded label used across screens.
class Pill extends StatelessWidget {
  const Pill(this.text, {super.key, this.color = MV.muted, this.icon});
  final String text;
  final Color color;
  final IconData? icon;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.14),
      borderRadius: BorderRadius.circular(99),
      border: Border.all(color: color.withValues(alpha: 0.35)),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
        ],
        Text(
          text,
          style: TextStyle(
            fontSize: 11,
            color: color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    ),
  );
}
