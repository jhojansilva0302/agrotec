/// Entidad de dominio que representa un Lote de Cultivo agrícola.
class LoteCultivo {
final int? id;
final String nombre;
final String tipoCultivo;
final double areaHectareas;
final DateTime fechaSiembra;
final String estadoFenologico;
final String iconoClave;
final double rendimientoEsperadoTonHa;
final double precioVentaTon;
final String ubicacionSector;
final String notas;
const LoteCultivo({
this.id,
required this.nombre,
required this.tipoCultivo,
required this.areaHectareas,
required this.fechaSiembra,
required this.estadoFenologico,
required this.iconoClave,
required this.rendimientoEsperadoTonHa,
required this.precioVentaTon,
this.ubicacionSector = '',
this.notas = '',
});
/// Producción total estimada del lote en toneladas métricas.
double get produccionEstimadaTon => areaHectareas * rendimientoEsperadoTonHa;
/// Ingreso bruto proyectado según producción esperada y precio de venta por tonelada.
double get ingresoBrutoProyectado => produccionEstimadaTon * precioVentaTon;
/// Días transcurridos desde la fecha de siembra.
int get diasDesdeSiembra {
final diff = DateTime.now().difference(fechaSiembra).inDays;
return diff < 0 ? 0 : diff;
}
LoteCultivo copyWith({
int? id,
String? nombre,
String? tipoCultivo,
double? areaHectareas,
DateTime? fechaSiembra,
String? estadoFenologico,
String? iconoClave,
double? rendimientoEsperadoTonHa,
double? precioVentaTon,
String? ubicacionSector,
String? notas,
}) {
return LoteCultivo(
id: id ?? this.id,
nombre: nombre ?? this.nombre,
tipoCultivo: tipoCultivo ?? this.tipoCultivo,
areaHectareas: areaHectareas ?? this.areaHectareas,
fechaSiembra: fechaSiembra ?? this.fechaSiembra,
estadoFenologico: estadoFenologico ?? this.estadoFenologico,
iconoClave: iconoClave ?? this.iconoClave,
rendimientoEsperadoTonHa:
rendimientoEsperadoTonHa ?? this.rendimientoEsperadoTonHa,
precioVentaTon: precioVentaTon ?? this.precioVentaTon,
ubicacionSector: ubicacionSector ?? this.ubicacionSector,
notas: notas ?? this.notas,
);
}
Map<String, dynamic> toMap() {
return {
if (id != null) 'id': id,
'nombre': nombre,
'tipo_cultivo': tipoCultivo,
'area_hectareas': areaHectareas,
'fecha_siembra': fechaSiembra.toIso8601String(),
'estado_fenologico': estadoFenologico,
'icono_clave': iconoClave,
'rendimiento_ton_ha': rendimientoEsperadoTonHa,
'precio_venta_ton': precioVentaTon,
'ubicacion_sector': ubicacionSector,
'notas': notas,
};
}
factory LoteCultivo.fromMap(Map<String, dynamic> map) {
return LoteCultivo(
id: map['id'] as int?,
nombre: map['nombre'] as String,
tipoCultivo: map['tipo_cultivo'] as String,
areaHectareas: (map['area_hectareas'] as num).toDouble(),
fechaSiembra: DateTime.parse(map['fecha_siembra'] as String),
estadoFenologico: map['estado_fenologico'] as String,
iconoClave: map['icono_clave'] as String,
rendimientoEsperadoTonHa: (map['rendimiento_ton_ha'] as num).toDouble(),
precioVentaTon: (map['precio_venta_ton'] as num).toDouble(),
ubicacionSector: (map['ubicacion_sector'] as String?) ?? '',
notas: (map['notas'] as String?) ?? '',
);
}
}
