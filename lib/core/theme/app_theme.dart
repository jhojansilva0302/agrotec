import 'package:material_ui/material_ui.dart';
import 'app_colors.dart';
/// Configuración central de temas Material Design 3 (Claro y Oscuro)
/// para AgroTrack.
class AppTheme {
AppTheme._();
static ThemeData get lightTheme {
const colorScheme = ColorScheme(
brightness: Brightness.light,
primary: AppColors.emeraldDeep,
onPrimary: Colors.white,
primaryContainer: AppColors.emeraldLightContainer,
onPrimaryContainer: Color(0xFF022C22),
secondary: AppColors.earthSecondary,
onSecondary: Colors.white,
secondaryContainer: AppColors.sandSurfaceContainer,
onSecondaryContainer: Color(0xFF27231C),
tertiary: AppColors.amberHarvest,
onTertiary: Colors.white,
tertiaryContainer: AppColors.amberLightContainer,
onTertiaryContainer: Color(0xFF451A03),
error: AppColors.alertDanger,
onError: Colors.white,
surface: AppColors.sandSurface,
onSurface: Color(0xFF1A2420),
surfaceContainerHighest: AppColors.sandSurfaceContainer,
onSurfaceVariant: Color(0xFF4D5953),
outline: AppColors.sandOutline,
outlineVariant: Color(0xFFE3DEC9),
);
return ThemeData(
useMaterial3: true,
colorScheme: colorScheme,
scaffoldBackgroundColor: AppColors.sandBackground,
appBarTheme: const AppBarTheme(
backgroundColor: AppColors.sandBackground,
foregroundColor: Color(0xFF1A2420),
elevation: 0,
scrolledUnderElevation: 0.5,
centerTitle: false,
titleTextStyle: TextStyle(
fontSize: 21,
fontWeight: FontWeight.w800,
color: Color(0xFF1A2420),
letterSpacing: -0.4,
),
),
cardTheme: CardThemeData(
color: AppColors.sandSurface,
elevation: 0,
margin: EdgeInsets.zero,
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(20),
side: const BorderSide(color: Color(0xFFE5DFCE), width: 1),
),
),
navigationBarTheme: NavigationBarThemeData(
backgroundColor: AppColors.sandSurface,
indicatorColor: AppColors.emeraldLightContainer,
elevation: 2,
height: 70,
labelTextStyle: WidgetStateProperty.resolveWith((states) {
final selected = states.contains(WidgetState.selected);
return TextStyle(
fontSize: 12,
fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
color: selected ? AppColors.emeraldDeep : const Color(0xFF5B6660),
);
}),
),
inputDecorationTheme: InputDecorationTheme(
filled: true,
fillColor: AppColors.sandSurface,
contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
border: OutlineInputBorder(
borderRadius: BorderRadius.circular(14),
borderSide: const BorderSide(color: AppColors.sandOutline),
),
enabledBorder: OutlineInputBorder(
borderRadius: BorderRadius.circular(14),
borderSide: const BorderSide(color: AppColors.sandOutline),
),
focusedBorder: OutlineInputBorder(
borderRadius: BorderRadius.circular(14),
borderSide: const BorderSide(color: AppColors.emeraldDeep, width: 2),
),
),
filledButtonTheme: FilledButtonThemeData(
style: FilledButton.styleFrom(
backgroundColor: AppColors.emeraldDeep,
foregroundColor: Colors.white,
padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(14),
),
textStyle: const TextStyle(
fontSize: 15,
fontWeight: FontWeight.w700,
),
),
),
floatingActionButtonTheme: FloatingActionButtonThemeData(
backgroundColor: AppColors.amberHarvest,
foregroundColor: Colors.white,
elevation: 3,
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(18),
),
),
);
}
static ThemeData get darkTheme {
const colorScheme = ColorScheme(
brightness: Brightness.dark,
primary: AppColors.emeraldBright,
onPrimary: Color(0xFF022C22),
primaryContainer: AppColors.emeraldDarkContainer,
onPrimaryContainer: Color(0xFFA7F3D0),
secondary: Color(0xFFD6CEBF),
onSecondary: Color(0xFF28231B),
secondaryContainer: AppColors.darkSurfaceContainer,
onSecondaryContainer: Color(0xFFEDE8DA),
tertiary: AppColors.amberBright,
onTertiary: Color(0xFF3B1D00),
tertiaryContainer: AppColors.amberDarkContainer,
onTertiaryContainer: Color(0xFFFDE68A),
error: AppColors.alertDangerDark,
onError: Color(0xFF450A0A),
surface: AppColors.darkSurface,
onSurface: Color(0xFFECFDF5),
surfaceContainerHighest: AppColors.darkSurfaceContainer,
onSurfaceVariant: Color(0xFFA3B8B0),
outline: AppColors.darkOutline,
outlineVariant: Color(0xFF1E362E),
);
return ThemeData(
useMaterial3: true,
colorScheme: colorScheme,
scaffoldBackgroundColor: AppColors.darkBackground,
appBarTheme: const AppBarTheme(
backgroundColor: AppColors.darkBackground,
foregroundColor: Color(0xFFECFDF5),
elevation: 0,
scrolledUnderElevation: 0.5,
centerTitle: false,
titleTextStyle: TextStyle(
fontSize: 21,
fontWeight: FontWeight.w800,
color: Color(0xFFECFDF5),
letterSpacing: -0.4,
),
),
cardTheme: CardThemeData(
color: AppColors.darkSurface,
elevation: 0,
margin: EdgeInsets.zero,
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(20),
side: const BorderSide(color: AppColors.darkOutline, width: 1),
),
),
navigationBarTheme: NavigationBarThemeData(
backgroundColor: AppColors.darkSurface,
indicatorColor: AppColors.emeraldDarkContainer,
elevation: 2,
height: 70,
labelTextStyle: WidgetStateProperty.resolveWith((states) {
final selected = states.contains(WidgetState.selected);
return TextStyle(
fontSize: 12,
fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
color: selected ? AppColors.emeraldBright : const Color(0xFF94A8A0),
);
}),
),
inputDecorationTheme: InputDecorationTheme(
filled: true,
fillColor: AppColors.darkSurfaceContainer,
contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
border: OutlineInputBorder(
borderRadius: BorderRadius.circular(14),
borderSide: const BorderSide(color: AppColors.darkOutline),
),
enabledBorder: OutlineInputBorder(
borderRadius: BorderRadius.circular(14),
borderSide: const BorderSide(color: AppColors.darkOutline),
),
focusedBorder: OutlineInputBorder(
borderRadius: BorderRadius.circular(14),
borderSide: const BorderSide(color: AppColors.emeraldBright, width: 2),
),
),
filledButtonTheme: FilledButtonThemeData(
style: FilledButton.styleFrom(
backgroundColor: AppColors.emeraldBright,
foregroundColor: const Color(0xFF022C22),
padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(14),
),
textStyle: const TextStyle(
fontSize: 15,
fontWeight: FontWeight.w700,
),
),
),
floatingActionButtonTheme: FloatingActionButtonThemeData(
backgroundColor: AppColors.amberBright,
foregroundColor: const Color(0xFF271300),
elevation: 3,
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(18),
),
),
);
}
}