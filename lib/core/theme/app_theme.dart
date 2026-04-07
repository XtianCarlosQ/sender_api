import 'package:flutter/material.dart';

/// Construye los temas visuales usados por la interfaz.
abstract final class AppTheme {
  /// Devuelve el tema claro con un contraste mas suave para no cansar la vista.
  static ThemeData light() {
    const Color surface = Color(0xFFE3E1DB);
    const Color surfaceHigh = Color(0xFFF1EEE7);
    const Color ink = Color(0xFF1C3138);
    const Color teal = Color(0xFF27535A);
    const Color cyan = Color(0xFF70999D);
    const Color accent = Color(0xFF416970);

    final ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: teal,
      brightness: Brightness.light,
      primary: teal,
      secondary: cyan,
      surface: surfaceHigh,
    ).copyWith(
      primary: teal,
      secondary: cyan,
      tertiary: accent,
      surface: surfaceHigh,
      onSurface: ink,
      error: const Color(0xFF9F3A32),
    );

    return _baseTheme(
      colorScheme: colorScheme,
      scaffoldBackgroundColor: surface,
      panelColor: const Color(0xFFFBF8F2).withValues(alpha: 0.88),
      inputFillColor: const Color(0xFFF4F1EA),
      cardColor: const Color(0xFFF9F7F2).withValues(alpha: 0.92),
      headerGradientSecondary: const Color(0xFFD5DDDA),
      headerGradientTertiary: const Color(0xFFE6E1D7),
      foregroundOnPrimaryButton: Colors.white,
      shadowColor: const Color(0x10000000),
      textColor: ink,
    );
  }

  /// Devuelve el tema oscuro con menor brillo y contraste agradable.
  static ThemeData dark() {
    const Color surface = Color(0xFF11181B);
    const Color surfaceHigh = Color(0xFF1B2529);
    const Color ink = Color(0xFFE5ECE8);
    const Color teal = Color(0xFF79B0B3);
    const Color cyan = Color(0xFF9AC8CB);
    const Color accent = Color(0xFF5E8D92);

    final ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: teal,
      brightness: Brightness.dark,
      primary: teal,
      secondary: cyan,
      surface: surfaceHigh,
    ).copyWith(
      primary: teal,
      secondary: cyan,
      tertiary: accent,
      surface: surfaceHigh,
      onSurface: ink,
      error: const Color(0xFFFF8C7C),
    );

    return _baseTheme(
      colorScheme: colorScheme,
      scaffoldBackgroundColor: surface,
      panelColor: const Color(0xFF182125).withValues(alpha: 0.94),
      inputFillColor: const Color(0xFF222D31),
      cardColor: const Color(0xFF1B2529).withValues(alpha: 0.95),
      headerGradientSecondary: const Color(0xFF142024),
      headerGradientTertiary: const Color(0xFF1B1F20),
      foregroundOnPrimaryButton: const Color(0xFF071012),
      shadowColor: const Color(0x26000000),
      textColor: ink,
    );
  }

  /// Crea la base comun para no duplicar reglas entre ambos temas.
  static ThemeData _baseTheme({
    required ColorScheme colorScheme,
    required Color scaffoldBackgroundColor,
    required Color panelColor,
    required Color inputFillColor,
    required Color cardColor,
    required Color headerGradientSecondary,
    required Color headerGradientTertiary,
    required Color foregroundOnPrimaryButton,
    required Color shadowColor,
    required Color textColor,
  }) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBackgroundColor,
      fontFamily: 'Segoe UI',
      extensions: <ThemeExtension<dynamic>>[
        SenderSurfacePalette(
          panelColor: panelColor,
          inputFillColor: inputFillColor,
          cardColor: cardColor,
          headerGradientSecondary: headerGradientSecondary,
          headerGradientTertiary: headerGradientTertiary,
          shadowColor: shadowColor,
        ),
      ],
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: Colors.transparent,
        foregroundColor: textColor,
        elevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: inputFillColor,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: colorScheme.primary.withValues(alpha: 0.14)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: colorScheme.primary.withValues(alpha: 0.14)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: colorScheme.secondary, width: 1.2),
        ),
      ),
      cardTheme: CardThemeData(
        color: cardColor,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        margin: EdgeInsets.zero,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: foregroundOnPrimaryButton,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colorScheme.primary,
          side: BorderSide(color: colorScheme.primary.withValues(alpha: 0.24)),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colorScheme.primary,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        ),
      ),
      textTheme: TextTheme(
        headlineMedium: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: textColor,
          letterSpacing: -0.4,
        ),
        titleLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: textColor),
        titleMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: textColor),
        bodyLarge: TextStyle(fontSize: 14, height: 1.4, color: textColor),
        bodyMedium: TextStyle(fontSize: 13, height: 1.35, color: textColor),
      ),
    );
  }
}

/// Agrupa colores de superficies para que la UI los reutilice por tema.
class SenderSurfacePalette extends ThemeExtension<SenderSurfacePalette> {
  /// Crea una paleta coherente para paneles, fondos y sombras.
  const SenderSurfacePalette({
    required this.panelColor,
    required this.inputFillColor,
    required this.cardColor,
    required this.headerGradientSecondary,
    required this.headerGradientTertiary,
    required this.shadowColor,
  });

  /// Color del contenedor principal flotante.
  final Color panelColor;

  /// Color interno de inputs y superficies tecnicas.
  final Color inputFillColor;

  /// Color base de las tarjetas.
  final Color cardColor;

  /// Segundo color del degradado del fondo.
  final Color headerGradientSecondary;

  /// Tercer color del degradado del fondo.
  final Color headerGradientTertiary;

  /// Sombra principal del panel.
  final Color shadowColor;

  @override
  SenderSurfacePalette copyWith({
    Color? panelColor,
    Color? inputFillColor,
    Color? cardColor,
    Color? headerGradientSecondary,
    Color? headerGradientTertiary,
    Color? shadowColor,
  }) {
    return SenderSurfacePalette(
      panelColor: panelColor ?? this.panelColor,
      inputFillColor: inputFillColor ?? this.inputFillColor,
      cardColor: cardColor ?? this.cardColor,
      headerGradientSecondary:
          headerGradientSecondary ?? this.headerGradientSecondary,
      headerGradientTertiary:
          headerGradientTertiary ?? this.headerGradientTertiary,
      shadowColor: shadowColor ?? this.shadowColor,
    );
  }

  @override
  SenderSurfacePalette lerp(
    covariant ThemeExtension<SenderSurfacePalette>? other,
    double t,
  ) {
    if (other is! SenderSurfacePalette) {
      return this;
    }

    return SenderSurfacePalette(
      panelColor: Color.lerp(panelColor, other.panelColor, t) ?? panelColor,
      inputFillColor:
          Color.lerp(inputFillColor, other.inputFillColor, t) ?? inputFillColor,
      cardColor: Color.lerp(cardColor, other.cardColor, t) ?? cardColor,
      headerGradientSecondary:
          Color.lerp(headerGradientSecondary, other.headerGradientSecondary, t) ??
          headerGradientSecondary,
      headerGradientTertiary:
          Color.lerp(headerGradientTertiary, other.headerGradientTertiary, t) ??
          headerGradientTertiary,
      shadowColor: Color.lerp(shadowColor, other.shadowColor, t) ?? shadowColor,
    );
  }
}
