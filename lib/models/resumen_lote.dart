import 'insumo_model.dart';
import 'lote_model.dart';
/// Modelo analítico que consolida los costos e indicadores financieros de un lote.
class ResumenFinancieroLote {
final LoteCultivo lote;
final List<InsumoCosto> insumos;
const ResumenFinancieroLote({
required this.lote,
required this.insumos,
});
double get inversionTotal =>
insumos.fold(0.0, (sum, item) => sum + item.costoTotal);
double get costoPorHectarea =>
lote.areaHectareas > 0 ? inversionTotal / lote.areaHectareas : 0.0;
double get produccionEstimadaTon => lote.produccionEstimadaTon;
double get ingresoProyectado => lote.ingresoBrutoProyectado;
double get gananciaNetaProyectada => ingresoProyectado - inversionTotal;
double get roiPorcentaje =>
inversionTotal > 0 ? (gananciaNetaProyectada / inversionTotal) * 100 : 0.0;
Map<String, double> get costosPorCategoria {
final Map<String, double> mapa = {};
for (final insumo in insumos) {
mapa[insumo.categoria] = (mapa[insumo.categoria] ?? 0.0) + insumo.costoTotal;
}
return mapa;
}
}
/// KPIs ejecutivos globales calculados para el Dashboard principal.
class DashboardMetrics {
final int totalLotes;
final int lotesListosCosecha;
final double hectareasTotales;
final double produccionTotalTon;
final double inversionTotalAcumulada;
final double ingresoTotalProyectado;
final Map<String, double> costosPorCategoria;
final Map<String, int> lotesPorEstado;
const DashboardMetrics({
required this.totalLotes,
required this.lotesListosCosecha,
required this.hectareasTotales,
required this.produccionTotalTon,
required this.inversionTotalAcumulada,
required this.ingresoTotalProyectado,
required this.costosPorCategoria,
required this.lotesPorEstado,
});
double get gananciaNetaTotal => ingresoTotalProyectado - inversionTotalAcumulada;
double get roiGlobalPorcentaje => inversionTotalAcumulada > 0
? (gananciaNetaTotal / inversionTotalAcumulada) * 100
: 0.0;
}