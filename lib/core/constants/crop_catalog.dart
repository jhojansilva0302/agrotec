import 'package:material_ui/material_ui.dart';
/// Metadatos agronómicos preconfigurados para tipos de cultivo,
/// etapas fenológicas y categorías de insumos.
class CropPreset {
final String clave;
final String nombre;
final IconData icono;
final Color colorBase;
final double rendimientoSugeridoTonHa;
final double precioSugeridoTon;
const CropPreset({
required this.clave,
required this.nombre,
required this.icono,
required this.colorBase,
required this.rendimientoSugeridoTonHa,
required this.precioSugeridoTon,
});
}
class EtapaFenologicaInfo {
final String nombre;
final IconData icono;
final double progreso;
final Color color;
const EtapaFenologicaInfo({
required this.nombre,
required this.icono,
required this.progreso,
required this.color,
});
}
class CropCatalog {
CropCatalog._();
static const List<CropPreset> cultivos = [
CropPreset(
clave: 'cafe',
nombre: 'Café Castillo',
icono: Icons.coffee_rounded,
colorBase: Color(0xFF7C2D12),
rendimientoSugeridoTonHa: 2.4,
precioSugeridoTon: 14800000,
),
CropPreset(
clave: 'aguacate',
nombre: 'Aguacate Hass',
icono: Icons.spa_rounded,
colorBase: Color(0xFF15803D),
rendimientoSugeridoTonHa: 11.5,
precioSugeridoTon: 6900000,
),
CropPreset(
clave: 'maiz',
nombre: 'Maíz Tecnificado',
icono: Icons.grass_rounded,
colorBase: Color(0xFFD97706),
rendimientoSugeridoTonHa: 7.2,
precioSugeridoTon: 1650000,
),
CropPreset(
clave: 'cacao',
nombre: 'Cacao Fino Aroma',
icono: Icons.eco_rounded,
colorBase: Color(0xFF92400E),
rendimientoSugeridoTonHa: 1.6,
precioSugeridoTon: 18500000,
),
CropPreset(
clave: 'tomate',
nombre: 'Tomate Invernadero',
icono: Icons.local_florist_rounded,
colorBase: Color(0xFFDC2626),
rendimientoSugeridoTonHa: 42.0,
precioSugeridoTon: 2400000,
),
CropPreset(
clave: 'platano',
nombre: 'Plátano Exportación',
icono: Icons.park_rounded,
colorBase: Color(0xFF047857),
rendimientoSugeridoTonHa: 16.0,
precioSugeridoTon: 2150000,
),
CropPreset(
clave: 'citricos',
nombre: 'Limón Tahití',
icono: Icons.wb_sunny_rounded,
colorBase: Color(0xFF65A30D),
rendimientoSugeridoTonHa: 22.0,
precioSugeridoTon: 2600000,
),
CropPreset(
clave: 'arroz',
nombre: 'Arroz Riego',
icono: Icons.water_drop_rounded,
colorBase: Color(0xFF0284C7),
rendimientoSugeridoTonHa: 6.8,
precioSugeridoTon: 1950000,
),
];
static const List<EtapaFenologicaInfo> etapas = [
EtapaFenologicaInfo(
nombre: 'Germinación',
icono: Icons.grain_rounded,
progreso: 0.20,
color: Color(0xFF0284C7),
),
EtapaFenologicaInfo(
nombre: 'Vegetativo',
icono: Icons.grass_rounded,
progreso: 0.42,
color: Color(0xFF059669),
),
EtapaFenologicaInfo(
nombre: 'Floración',
icono: Icons.local_florist_rounded,
progreso: 0.65,
color: Color(0xFF7C3AED),
),
EtapaFenologicaInfo(
nombre: 'Fructificación',
icono: Icons.spa_rounded,
progreso: 0.85,
color: Color(0xFFD97706),
),
EtapaFenologicaInfo(
nombre: 'Cosecha',
icono: Icons.agriculture_rounded,
progreso: 1.00,
color: Color(0xFF15803D),
),
];
static const List<String> categoriasInsumo = [
'Fertilizantes',
'Riego',
'Mano de Obra',
'Fitosanitarios',
'Semillas y Maquinaria',
];
static const List<String> unidadesMedida = [
'Bultos 50kg',
'Jornales',
'Litros',
'Horas riego',
'Kilogramos',
'Horas máq.',
'Global',
];
static CropPreset presetPorClave(String clave) {
return cultivos.firstWhere(
(c) => c.clave == clave,
orElse: () => cultivos.first,
);
}
static EtapaFenologicaInfo etapaPorNombre(String nombre) {
return etapas.firstWhere(
(e) => e.nombre.toLowerCase() == nombre.toLowerCase(),
orElse: () => etapas[1],
);
}
static IconData iconoCategoria(String categoria) {
switch (categoria) {
case 'Fertilizantes':
return Icons.science_rounded;
case 'Riego':
return Icons.water_drop_rounded;
case 'Mano de Obra':
return Icons.engineering_rounded;
case 'Fitosanitarios':
return Icons.shield_rounded;
case 'Semillas y Maquinaria':
default:
return Icons.agriculture_rounded;
}
}
}