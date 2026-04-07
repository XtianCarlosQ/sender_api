import 'package:flutter/material.dart';

/// Construye los temas visuales usados por la interfaz.
abstract final class AppTheme {
  /// Devuelve el tema claro con vidrio luminoso y azul puro protagonista.
  static ThemeData light() {
    const Color surface = Color(0xFFF1F7FF);
    const Color surfaceHigh = Color(0xFFE4F0FF);
    const Color ink = Color(0xFF0B1B35);
    const Color primaryBlue = Color(0xFF005CFF);
    const Color electricBlue = Color(0xFF0A84FF);
    const Color accentBlue = Color(0xFF46C2FF);

    final ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: primaryBlue,
      brightness: Brightness.light,
      primary: primaryBlue,
      secondary: electricBlue,
      surface: surfaceHigh,
    ).copyWith(
      primary: primaryBlue,
      secondary: electricBlue,
      tertiary: accentBlue,
      surface: surfaceHigh,
      onSurface: ink,
      error: const Color(0xFFD94A4A),
      outline: const Color(0xFF60A5FA),
    );

    return _baseTheme(
      colorScheme: colorScheme,
      scaffoldBackgroundColor: surface,
      panelColor: const Color(0xBFFFFFFF),
      inputFillColor: const Color(0xD9F4F8FF),
      cardColor: const Color(0xB3FFFFFF),
      headerGradientSecondary: const Color(0xFFD7EBFF),
      headerGradientTertiary: const Color(0xFFF9FBFF),
      foregroundOnPrimaryButton: Colors.white,
      shadowColor: const Color(0x22005CFF),
      textColor: ink,
      panelBorderColor: const Color(0x800A84FF),
      neonGlowColor: const Color(0xFF0A84FF),
      neonSoftColor: const Color(0xFF67D4FF),
      chipColor: const Color(0xBFEAF4FF),
      codePanelColor: const Color(0xD9EEF6FF),
    );
  }

  /// Devuelve el tema oscuro principal inspirado en paneles sci-fi azules.
  static ThemeData dark() {
    const Color surface = Color(0xFF040B16);
    const Color surfaceHigh = Color(0xFF0A1426);
    const Color ink = Color(0xFFEAF7FF);
    const Color primaryBlue = Color(0xFF006CFF);
    const Color electricBlue = Color(0xFF1EA7FF);
    const Color accentBlue = Color(0xFF6EDDFF);

    final ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: primaryBlue,
      brightness: Brightness.dark,
      primary: primaryBlue,
      secondary: electricBlue,
      surface: surfaceHigh,
    ).copyWith(
      primary: primaryBlue,
      secondary: electricBlue,
      tertiary: accentBlue,
      surface: surfaceHigh,
      onSurface: ink,
      error: const Color(0xFFFF8F88),
      outline: const Color(0xFF1D4ED8),
    );

    return _baseTheme(
      colorScheme: colorScheme,
      scaffoldBackgroundColor: surface,
      panelColor: const Color(0xA60A1322),
      inputFillColor: const Color(0xCC0A1B33),
      cardColor: const Color(0xB30A1730),
      headerGradientSecondary: const Color(0xFF081428),
      headerGradientTertiary: const Color(0xFF030813),
      foregroundOnPrimaryButton: Colors.white,
      shadowColor: const Color(0x66008CFF),
      textColor: ink,
      panelBorderColor: const Color(0xAA39B8FF),
      neonGlowColor: const Color(0xFF2EA7FF),
      neonSoftColor: const Color(0xFF8AF2FF),
      chipColor: const Color(0x9909162D),
      codePanelColor: const Color(0xD9091426),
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
    required Color panelBorderColor,
    required Color neonGlowColor,
    required Color neonSoftColor,
    required Color chipColor,
    required Color codePanelColor,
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
          panelBorderColor: panelBorderColor,
          neonGlowColor: neonGlowColor,
          neonSoftColor: neonSoftColor,
          chipColor: chipColor,
          codePanelColor: codePanelColor,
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
        labelStyle: TextStyle(color: textColor.withValues(alpha: 0.86)),
        hintStyle: TextStyle(color: textColor.withValues(alpha: 0.42)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: panelBorderColor.withValues(alpha: 0.32)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: panelBorderColor.withValues(alpha: 0.32)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: neonSoftColor, width: 1.4),
        ),
      ),
      cardTheme: CardThemeData(
        color: cardColor,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        margin: EdgeInsets.zero,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith<Color>(
            (Set<WidgetState> states) {
              if (states.contains(WidgetState.hovered)) {
                return neonGlowColor;
              }
              return colorScheme.primary;
            },
          ),
          foregroundColor: WidgetStateProperty.all<Color>(foregroundOnPrimaryButton),
          padding: WidgetStateProperty.all<EdgeInsetsGeometry>(
            const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          ),
          shape: WidgetStateProperty.all<OutlinedBorder>(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
          side: WidgetStateProperty.all<BorderSide>(
            BorderSide(color: neonSoftColor.withValues(alpha: 0.55)),
          ),
          elevation: WidgetStateProperty.resolveWith<double>(
            (Set<WidgetState> states) => states.contains(WidgetState.hovered) ? 10 : 0,
          ),
          shadowColor: WidgetStateProperty.all<Color>(neonGlowColor.withValues(alpha: 0.45)),
          overlayColor: WidgetStateProperty.all<Color>(neonSoftColor.withValues(alpha: 0.12)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ButtonStyle(
          foregroundColor: WidgetStateProperty.resolveWith<Color>(
            (Set<WidgetState> states) {
              if (states.contains(WidgetState.hovered)) {
                return neonSoftColor;
              }
              return colorScheme.secondary;
            },
          ),
          side: WidgetStateProperty.resolveWith<BorderSide>(
            (Set<WidgetState> states) {
              if (states.contains(WidgetState.hovered)) {
                return BorderSide(color: neonSoftColor.withValues(alpha: 0.9));
              }
              return BorderSide(color: panelBorderColor.withValues(alpha: 0.55));
            },
          ),
          padding: WidgetStateProperty.all<EdgeInsetsGeometry>(
            const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          ),
          shape: WidgetStateProperty.all<OutlinedBorder>(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
          overlayColor: WidgetStateProperty.all<Color>(neonSoftColor.withValues(alpha: 0.10)),
          backgroundColor: WidgetStateProperty.resolveWith<Color>(
            (Set<WidgetState> states) {
              if (states.contains(WidgetState.hovered)) {
                return panelBorderColor.withValues(alpha: 0.10);
              }
              return Colors.transparent;
            },
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colorScheme.secondary,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        ),
      ),
      iconTheme: IconThemeData(color: colorScheme.secondary),
      textTheme: TextTheme(
        headlineMedium: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: textColor,
          letterSpacing: -0.4,
        ),
        titleLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: textColor,
        ),
        titleMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
        bodyLarge: TextStyle(fontSize: 14, height: 1.4, color: textColor),
        bodyMedium: TextStyle(fontSize: 13, height: 1.35, color: textColor),
      ),
    );
  }
}

/// Agrupa colores de superficies para que la UI los reutilice por tema.
class SenderSurfacePalette extends ThemeExtension<SenderSurfacePalette> {
  /// Crea una paleta coherente para paneles, fondos, bordes y brillos.
  const SenderSurfacePalette({
    required this.panelColor,
    required this.inputFillColor,
    required this.cardColor,
    required this.headerGradientSecondary,
    required this.headerGradientTertiary,
    required this.shadowColor,
    required this.panelBorderColor,
    required this.neonGlowColor,
    required this.neonSoftColor,
    required this.chipColor,
    required this.codePanelColor,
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

  /// Color del borde de vidrio.
  final Color panelBorderColor;

  /// Azul intenso usado para halos y brillos.
  final Color neonGlowColor;

  /// Azul claro usado para reflejos suaves.
  final Color neonSoftColor;

  /// Fondo de chips y micro paneles.
  final Color chipColor;

  /// Fondo de paneles tecnicos tipo consola/codigo.
  final Color codePanelColor;

  @override
  SenderSurfacePalette copyWith({
    Color? panelColor,
    Color? inputFillColor,
    Color? cardColor,
    Color? headerGradientSecondary,
    Color? headerGradientTertiary,
    Color? shadowColor,
    Color? panelBorderColor,
    Color? neonGlowColor,
    Color? neonSoftColor,
    Color? chipColor,
    Color? codePanelColor,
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
      panelBorderColor: panelBorderColor ?? this.panelBorderColor,
      neonGlowColor: neonGlowColor ?? this.neonGlowColor,
      neonSoftColor: neonSoftColor ?? this.neonSoftColor,
      chipColor: chipColor ?? this.chipColor,
      codePanelColor: codePanelColor ?? this.codePanelColor,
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
      panelBorderColor:
          Color.lerp(panelBorderColor, other.panelBorderColor, t) ??
          panelBorderColor,
      neonGlowColor:
          Color.lerp(neonGlowColor, other.neonGlowColor, t) ?? neonGlowColor,
      neonSoftColor:
          Color.lerp(neonSoftColor, other.neonSoftColor, t) ?? neonSoftColor,
      chipColor: Color.lerp(chipColor, other.chipColor, t) ?? chipColor,
      codePanelColor:
          Color.lerp(codePanelColor, other.codePanelColor, t) ?? codePanelColor,
    );
  }
}
