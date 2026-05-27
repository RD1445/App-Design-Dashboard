// lib/theme/theme.dart

import 'package:flutter/material.dart';

class AppTheme {

  // ================= COLORS =================

  static const Color background =
      Color(0xFF070B10);

  static const Color cardBackground =
      Color(0xFF141B24);

  static const Color cardBackground2 =
      Color(0xFF10161D);

  static const Color fieldBackground =
      Color(0xFF0D131A);

  static const Color cyan =
      Color(0xFF00D9FF);

  static const Color cyanGlow =
      Color(0xFF00E5FF);

  static const Color blue =
      Color(0xFF0066FF);

  static const Color green =
      Color(0xFF00E676);

  static const Color orange =
      Color(0xFFFFA726);

  static const Color red =
      Color(0xFFFF5252);

  static const Color purple =
      Color(0xFFB388FF);

  // ================= MAIN THEME =================

  static ThemeData darkTheme =
      ThemeData(

    useMaterial3: true,

    brightness: Brightness.dark,

    scaffoldBackgroundColor:
        background,

    primaryColor: cyan,

    fontFamily: 'Roboto',

    splashColor: Colors.transparent,

    highlightColor:
        Colors.transparent,

    colorScheme:
        const ColorScheme.dark(
      primary: cyan,
      secondary: cyanGlow,
      surface: cardBackground,
    ),

    // ================= APPBAR =================

    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: false,
      backgroundColor:
          Colors.transparent,

      iconTheme: IconThemeData(
        color: Colors.white,
      ),

      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
    ),

    // ================= TEXT =================

    textTheme: const TextTheme(

      headlineLarge: TextStyle(
        color: Colors.white,
        fontSize: 34,
        fontWeight: FontWeight.bold,
      ),

      headlineMedium: TextStyle(
        color: Colors.white,
        fontSize: 28,
        fontWeight: FontWeight.bold,
      ),

      headlineSmall: TextStyle(
        color: Colors.white,
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),

      bodyLarge: TextStyle(
        color: Colors.white,
        fontSize: 16,
      ),

      bodyMedium: TextStyle(
        color: Colors.white70,
        fontSize: 14,
      ),

      bodySmall: TextStyle(
        color: Colors.grey,
        fontSize: 12,
      ),
    ),

    // ================= INPUT =================

    inputDecorationTheme:
        InputDecorationTheme(

      filled: true,

      fillColor: fieldBackground,

      contentPadding:
          const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 22,
      ),

      hintStyle: TextStyle(
        color:
            Colors.grey.shade600,
        fontSize: 14,
      ),

      prefixIconColor:
          Colors.grey,

      suffixIconColor:
          Colors.grey,

      border: OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(
                18),

        borderSide: BorderSide(
          color: Colors.white
              .withOpacity(0.05),
        ),
      ),

      enabledBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(
                18),

        borderSide: BorderSide(
          color: Colors.white
              .withOpacity(0.05),
        ),
      ),

      focusedBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(
                18),

        borderSide:
            const BorderSide(
          color: cyan,
          width: 1.4,
        ),
      ),
    ),

    // ================= BUTTON =================

    elevatedButtonTheme:
        ElevatedButtonThemeData(

      style:
          ElevatedButton.styleFrom(

        backgroundColor: cyan,

        foregroundColor:
            Colors.black,

        elevation: 16,

        shadowColor:
            cyan.withOpacity(0.4),

        minimumSize:
            const Size(
          double.infinity,
          58,
        ),

        shape:
            RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(
                  18),
        ),

        textStyle:
            const TextStyle(
          fontWeight:
              FontWeight.bold,
          fontSize: 15,
          letterSpacing: 1,
        ),
      ),
    ),

    // ================= SWITCH =================

    switchTheme: SwitchThemeData(
      thumbColor:
          WidgetStateProperty.all(
        cyan,
      ),

      trackColor:
          WidgetStateProperty.all(
        cyan.withOpacity(0.35),
      ),
    ),

    // ================= CHECKBOX =================

    checkboxTheme:
        CheckboxThemeData(
      fillColor:
          WidgetStateProperty.all(
        cyan,
      ),

      shape:
          RoundedRectangleBorder(
        borderRadius:
            BorderRadius.circular(
                6),
      ),
    ),

    // ================= BOTTOM NAV =================

    bottomNavigationBarTheme:
        BottomNavigationBarThemeData(

      backgroundColor:
          cardBackground,

      selectedItemColor:
          cyan,

      unselectedItemColor:
          Colors.grey.shade500,

      elevation: 0,

      type:
          BottomNavigationBarType.fixed,

      selectedLabelStyle:
          const TextStyle(
        fontWeight:
            FontWeight.w600,
        fontSize: 12,
      ),

      unselectedLabelStyle:
          const TextStyle(
        fontSize: 11,
      ),
    ),

    // ================= CARD =================

    cardTheme: CardThemeData(
  color: cardBackground,
  elevation: 0,

  shape:
      RoundedRectangleBorder(
    borderRadius:
        BorderRadius.circular(28),
  ),

  margin: EdgeInsets.zero,
),

    // ================= ICON =================

    iconTheme: const IconThemeData(
      color: Colors.white,
      size: 24,
    ),

    // ================= DIVIDER =================

    dividerTheme:
        DividerThemeData(
      color:
          Colors.white.withOpacity(
              0.06),
      thickness: 1,
    ),

    // ================= PROGRESS =================

    progressIndicatorTheme:
        const ProgressIndicatorThemeData(
      color: cyan,
      linearTrackColor:
          Color(0x221FFFFFF),
    ),
  );

  // ================= COMMON DECORATIONS =================

  static BoxDecoration glassCard({
    Color glowColor = cyan,
  }) {
    return BoxDecoration(

      borderRadius:
          BorderRadius.circular(30),

      gradient:
          const LinearGradient(
        begin: Alignment.topLeft,
        end:
            Alignment.bottomRight,
        colors: [
          cardBackground,
          cardBackground2,
        ],
      ),

      border: Border.all(
        color:
            glowColor.withOpacity(
                0.12),
      ),

      boxShadow: [
        BoxShadow(
          color:
              glowColor.withOpacity(
                  0.10),
          blurRadius: 24,
          spreadRadius: 2,
        ),
      ],
    );
  }

  // ================= ICON CONTAINER =================

  static BoxDecoration iconBox(
    Color color,
  ) {
    return BoxDecoration(
      borderRadius:
          BorderRadius.circular(20),

      color:
          color.withOpacity(0.12),
    );
  }

  // ================= BUTTON GRADIENT =================

  static const LinearGradient
  primaryGradient =
      LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      cyanGlow,
      blue,
    ],
  );
}