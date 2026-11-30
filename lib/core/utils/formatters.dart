import 'package:intl/intl.dart';
/// Utilidades de formato numérico, monetario y de fechas para AgroTrack.
class AppFormatters {
AppFormatters._();
static final NumberFormat _integerFormatter = NumberFormat('#,##0', 'es_CO');
static final NumberFormat _decimalFormatter = NumberFormat('#,##0.0', 'es_CO');
static const List<String> _mesesCortos = [
'ene',
'feb',
'mar',
'abr',
'may',
'jun',
'jul',
'ago',
'sep',
'oct',
'nov',
'dic',
];
static String moneda(double valor) {
final redondeado = valor.round();
if (redondeado < 0) {
return '-\$ ${_integerFormatter.format(redondeado.abs())}';
}
return '\$ ${_integerFormatter.format(redondeado)}';
}
static String monedaCompacta(double valor) {
final absVal = valor.abs();
final sign = valor < 0 ? '-' : '';
if (absVal >= 1000000000) {
return '$sign\$ ${(absVal / 1000000000).toStringAsFixed(1).replaceAll('.', ',')} mil M';
}
if (absVal >= 1000000) {
return '$sign\$ ${(absVal / 1000000).toStringAsFixed(1).replaceAll('.', ',')} M';
}
if (absVal >= 1000) {
return '$sign\$ ${(absVal / 1000).toStringAsFixed(0)} mil';
}
return moneda(valor);
}
static String decimal(double valor) {
return _decimalFormatter.format(valor);
}
static String hectareas(double valor) {
return '${_decimalFormatter.format(valor)} ha';
}
static String toneladas(double valor) {
return '${_decimalFormatter.format(valor)} t';
}
static String porcentaje(double valor, {bool conSigno = true}) {
final signo = (conSigno && valor > 0) ? '+' : '';
return '$signo${valor.toStringAsFixed(1).replaceAll('.', ',')} %';
}
static String fechaCorta(DateTime fecha) {
final mes = _mesesCortos[fecha.month - 1];
return '${fecha.day.toString().padLeft(2, '0')} $mes ${fecha.year}';
}
}