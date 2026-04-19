// lib/utils/tema.dart

import 'package:flutter/material.dart';

class TemaApp {
  // Paleta simplificada
  static const Color primario = Color(0xFF6D5CE7);
  static const Color primarioSuave = Color(0xFFF1EFFE);

  static const Color fondo = Color(0xFFFAFAFA);
  static const Color superficie = Colors.white;

  static const Color textoOscuro = Color(0xFF1F2937);
  static const Color textoGris = Color(0xFF6B7280);
  static const Color textoMuyGris = Color(0xFFB0B5BD);
  static const Color borde = Color(0xFFEEEEEE);

  static const Color rojo = Color(0xFFE74C3C);

  // Aliases por compatibilidad con el código existente de otras pantallas
  static const Color moradoPrimario = primario;
  static const Color moradoClaro = primarioSuave;
  static const Color moradoMedio = primario;
  static const Color moradoOscuro = primario;
  static const Color fondoClaro = fondo;
  static const Color superficieBlanca = superficie;
  static const Color bordeGris = borde;
  static const Color verde = Color(0xFF10B981);

  static ThemeData get tema => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primario,
      brightness: Brightness.light,
    ).copyWith(
      primary: primario,
      surface: fondo,
    ),
    scaffoldBackgroundColor: fondo,
    appBarTheme: const AppBarTheme(
      backgroundColor: superficie,
      foregroundColor: textoOscuro,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: textoOscuro,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primario,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        textStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: superficie,
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: borde),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: borde),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: primario, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: rojo),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: rojo, width: 1.5),
      ),
      labelStyle: const TextStyle(color: textoGris, fontSize: 14),
      hintStyle: const TextStyle(color: textoMuyGris, fontSize: 14),
    ),
  );

  // Íconos por categoría (versión outline, más sutil)
  static IconData iconoCategoria(String categoria) {
    switch (categoria) {
      case 'Alimentación':
        return Icons.restaurant_outlined;
      case 'Transporte':
        return Icons.directions_car_outlined;
      case 'Salud':
        return Icons.favorite_outline;
      case 'Entretenimiento':
        return Icons.movie_outlined;
      case 'Ropa':
        return Icons.checkroom_outlined;
      case 'Educación':
        return Icons.school_outlined;
      case 'Hogar':
        return Icons.home_outlined;
      default:
        return Icons.category_outlined;
    }
  }

  // Un solo color de acento para todas las categorías
  static Color colorCategoria(String categoria) => primario;
}