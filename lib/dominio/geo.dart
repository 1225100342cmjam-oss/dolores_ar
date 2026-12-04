// ═══════════════════════════════════════════════════════════════════
// MATEMÁTICAS DE LA RA (Dart puro: NO importa Flutter ni plugins)
//   Ronda 1 → distancia (Haversine)
//   Ronda 2 → rumbo y ángulos
//   Ronda 3 → campo de visión y formato
// ═══════════════════════════════════════════════════════════════════
import 'dart:math' as math;

// ─── RONDA 1 · Ciclo 1.2 · 🟢 VERDE: ¿a qué distancia está? ─────────

class Coordenada {
  final double lat;
  final double lon;
  const Coordenada(this.lat, this.lon);

  /// 5 decimales ≈ 1 metro de precisión: útil para la tarea de campo (Ronda 9).
  @override
  String toString() => '(${lat.toStringAsFixed(5)}, ${lon.toStringAsFixed(5)})';
}

const double _radioTierra = 6371000.0; // metros

double _rad(double grados) => grados * math.pi / 180;
double _grados(double rad) => rad * 180 / math.pi;

/// Distancia en metros entre dos puntos de la Tierra (fórmula de Haversine).
/// La Tierra es (casi) una esfera: Pitágoras con lat/lon como x/y falla.
double distanciaMetros(Coordenada a, Coordenada b) {
  // 1) Diferencias de latitud y longitud, en radianes (sin/cos usan radianes).
  final dLat = _rad(b.lat - a.lat);
  final dLon = _rad(b.lon - a.lon);
  // 2) h = "qué tan separados están"; el coseno de la latitud compensa que
  //    los meridianos se juntan hacia los polos.
  final h = math.pow(math.sin(dLat / 2), 2) +
      math.cos(_rad(a.lat)) *
          math.cos(_rad(b.lat)) *
          math.pow(math.sin(dLon / 2), 2);
  // 3) 2·R·asin(√h) lo convierte en metros. El clamp(0,1) protege contra
  //    errores de redondeo (asin explota con 1.0000000002).
  return 2 * _radioTierra * math.asin(math.sqrt(h.clamp(0.0, 1.0).toDouble()));
}

// ─── RONDA 2 · Ciclo 2.2 · 🟢 VERDE: ¿hacia dónde queda? ────────────

/// Rumbo (0° = norte, 90° = este, 180° = sur, 270° = oeste) para ir de [a] a [b].
double rumboGrados(Coordenada a, Coordenada b) {
  final dLon = _rad(b.lon - a.lon);
  final lat1 = _rad(a.lat);
  final lat2 = _rad(b.lat);
  final y = math.sin(dLon) * math.cos(lat2);
  final x = math.cos(lat1) * math.sin(lat2) -
      math.sin(lat1) * math.cos(lat2) * math.cos(dLon);
  // atan2 da -180°..180°; lo normalizamos a 0°..360°.
  return normalizar360(_grados(math.atan2(y, x)));
}

/// Lleva cualquier ángulo al rango 0 <= g < 360.
/// El módulo doble es seguro en cualquier lenguaje.
double normalizar360(double g) => ((g % 360) + 360) % 360;

/// Cuánto hay que girar (en grados, de -180 a 180) para pasar de [actual]
/// a [objetivo]. Positivo = girar a la derecha.
/// Resuelve el bug número uno de las brújulas: el salto 359° → 1°.
double diferenciaAngular(double objetivo, double actual) {
  var d = normalizar360(objetivo - actual);
  if (d > 180) d -= 360; // siempre el camino corto del círculo
  return d;
}

/// Filtro pasa-bajas circular: suaviza la brújula sin romperse en 359°/0°.
/// [alfa] cerca de 0 = muy suave y lento; cerca de 1 = rápido y tembloroso.
/// ⚠️ NUNCA promedies ángulos directamente: el promedio de 350° y 10° sería
/// 180° (sur) en lugar de 0° (norte). Siempre se promedia con la diferencia.
double suavizarAngulo(double anterior, double nuevo, {double alfa = 0.2}) =>
    normalizar360(anterior + alfa * diferenciaAngular(nuevo, anterior));

// ─── RONDA 3 · Ciclo 3.2 · 🟢 VERDE: de ángulo a pantalla ───────────

/// Posición horizontal en pantalla (0 = borde izquierdo, 1 = borde derecho)
/// o null si el objeto queda fuera del campo de visión de la cámara.
/// Fórmula: x = 0.5 + diferencia / campoVision.
/// Devolver double? es mejor que un número mágico como -1: Dart te obliga a
/// revisar el caso null.
double? posicionHorizontal(double diferencia, {double campoVision = 60}) {
  if (diferencia.abs() > campoVision / 2) return null;
  return 0.5 + diferencia / campoVision;
}

String formatearDistancia(double metros) => metros < 1000
    ? '${metros.round()} m'
    : '${(metros / 1000).toStringAsFixed(1)} km';

/// Punto cardinal más cercano (cada uno abarca 45°).
String nombreCardinal(double grados) {
  const puntos = ['N', 'NE', 'E', 'SE', 'S', 'SO', 'O', 'NO'];
  return puntos[((normalizar360(grados) + 22.5) ~/ 45) % 8];
}
