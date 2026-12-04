// ═══════════════════════════════════════════════════════════════════
// RONDA 4 · Ciclo 4.2 · 🟢 VERDE: el motor de realidad aumentada
// Función PURA: mismas entradas, mismas salidas, sin efectos secundarios.
// ═══════════════════════════════════════════════════════════════════
import 'geo.dart';
import 'lugar.dart';

/// Un lugar ya convertido a "coordenadas de pantalla".
class LugarVisible {
  final Lugar lugar;
  final double distancia; // metros
  final double x; // 0 izquierda .. 1 derecha
  final double profundidad; // 0 = pegado a ti .. 1 = en el límite del radio
  final double escala; // 1.2 cerca .. 0.6 lejos
  const LugarVisible(
      this.lugar, this.distancia, this.x, this.profundidad, this.escala);
}

/// Dado dónde estás y hacia dónde miras, ¿qué lugares aparecen en pantalla
/// y en qué posición?
List<LugarVisible> calcularVisibles({
  required Coordenada usuario,
  required double rumbo,
  required List<Lugar> lugares,
  double campoVision = 60,
  double radioMax = 2000,
}) {
  final resultado = <LugarVisible>[];
  for (final l in lugares) {
    // 1) ¿Está dentro del radio?
    final d = distanciaMetros(usuario, l.coordenada);
    if (d > radioMax) continue;
    // 2) ¿Cuánto hay que girar para verlo? (camino corto, sin el bug del 0°)
    final dif = diferenciaAngular(rumboGrados(usuario, l.coordenada), rumbo);
    // 3) ¿Cae dentro del abanico de la cámara?
    final x = posicionHorizontal(dif, campoVision: campoVision);
    if (x == null) continue;
    // 4) Trucos de perspectiva: lo lejano es más pequeño (1.2 → 0.6).
    final profundidad = (d / radioMax).clamp(0.0, 1.0).toDouble();
    resultado.add(LugarVisible(l, d, x, profundidad, 1.2 - 0.6 * profundidad));
  }
  // Los lejanos primero: así los cercanos se dibujan encima y los tapan.
  resultado.sort((a, b) => b.distancia.compareTo(a.distancia));
  return resultado;
}
