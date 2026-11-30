import 'package:material_ui/material_ui.dart';
/// Paleta cromática oficial de AgroTrack bajo lineamientos Material Design 3.
/// Combina tonos esmeralda profundo (vigor vegetal), arena orgánica (suelo)
/// y acentos ámbar cosecha (rentabilidad y alertas operativas).
class AppColors {
AppColors._();
// Tonos principales: Esmeralda Profundo
static const Color emeraldDeep = Color(0xFF065F46);
static const Color emeraldPrimary = Color(0xFF047857);
static const Color emeraldBright = Color(0xFF10B981);
static const Color emeraldLightContainer = Color(0xFFD1FAE5);
static const Color emeraldDarkContainer = Color(0xFF064E3B);
// Tonos secundarios: Arena y Tierra Orgánica (Modo Claro)
static const Color sandBackground = Color(0xFFF6F3EA);
static const Color sandSurface = Color(0xFFFFFDF8);
static const Color sandSurfaceContainer = Color(0xFFEDE8DA);
static const Color sandOutline = Color(0xFFD5CEBC);
static const Color earthSecondary = Color(0xFF5A5243);
// Superficies Nocturnas: Bosque Obsidiana (Modo Oscuro)
static const Color darkBackground = Color(0xFF0B1512);
static const Color darkSurface = Color(0xFF12211C);
static const Color darkSurfaceContainer = Color(0xFF1B3029);
static const Color darkOutline = Color(0xFF2D4A40);
// Acentos: Ámbar Cosecha
static const Color amberHarvest = Color(0xFFD97706);
static const Color amberBright = Color(0xFFF59E0B);
static const Color amberLightContainer = Color(0xFFFEF3C7);
static const Color amberDarkContainer = Color(0xFF451A03);
// Estados semánticos
static const Color profitPositive = Color(0xFF15803D);
static const Color profitPositiveDark = Color(0xFF34D399);
static const Color alertDanger = Color(0xFFB91C1C);
static const Color alertDangerDark = Color(0xFFF87171);
static const Color waterBlue = Color(0xFF0284C7);
static const Color waterBlueDark = Color(0xFF38BDF8);
/// Colores armónicos por categoría de insumo para gráficas y etiquetas.
static Color colorForCategory(String categoria, {bool isDark = false}) {
switch (categoria) {
case 'Fertilizantes':
return isDark ? const Color(0xFF34D399) : const Color(0xFF059669);
case 'Riego':
return isDark ? const Color(0xFF38BDF8) : const Color(0xFF0284C7);
case 'Mano de Obra':
return isDark ? const Color(0xFFFBBF24) : const Color(0xFFD97706);
case 'Fitosanitarios':
return isDark ? const Color(0xFFA78BFA) : const Color(0xFF7C3AED);
case 'Semillas y Maquinaria':
default:
return isDark ? const Color(0xFFF472B6) : const Color(0xFFBE185D);
}
}
}