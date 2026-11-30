/// Entidad de dominio que representa un Insumo o Costo operativo
/// aplicado a un Lote de Cultivo específico.
class InsumoCosto {
final int? id;
final int loteId;
final String concepto;
final String categoria;
final double cantidad;
final String unidad;
final double costoUnitario;
final DateTime fechaRegistro;
final String notas;
const InsumoCosto({
this.id,
required this.loteId,
required this.concepto,
required this.categoria,
required this.cantidad,
required this.unidad,
required this.costoUnitario,
required this.fechaRegistro,
this.notas = '',
});
/// Cálculo automático del subtotal invertido en este registro.
double get costoTotal => cantidad * costoUnitario;
InsumoCosto copyWith({
int? id,
int? loteId,
String? concepto,
String? categoria,
double? cantidad,
String? unidad,
double? costoUnitario,
DateTime? fechaRegistro,
String? notas,
}) {
return InsumoCosto(
id: id ?? this.id,
loteId: loteId ?? this.loteId,
concepto: concepto ?? this.concepto,
categoria: categoria ?? this.categoria,
cantidad: cantidad ?? this.cantidad,
unidad: unidad ?? this.unidad,
costoUnitario: costoUnitario ?? this.costoUnitario,
fechaRegistro: fechaRegistro ?? this.fechaRegistro,
notas: notas ?? this.notas,
);
}
Map<String, dynamic> toMap() {
return {
if (id != null) 'id': id,
'lote_id': loteId,
'concepto': concepto,
'categoria': categoria,
'cantidad': cantidad,
'unidad': unidad,
'costo_unitario': costoUnitario,
'fecha_registro': fechaRegistro.toIso8601String(),
'notas': notas,
};
}
factory InsumoCosto.fromMap(Map<String, dynamic> map) {
return InsumoCosto(
id: map['id'] as int?,
loteId: map['lote_id'] as int,
concepto: map['concepto'] as String,
categoria: map['categoria'] as String,
cantidad: (map['cantidad'] as num).toDouble(),
unidad: map['unidad'] as String,
costoUnitario: (map['costo_unitario'] as num).toDouble(),
fechaRegistro: DateTime.parse(map['fecha_registro'] as String),
notas: (map['notas'] as String?) ?? '',
);
}
}