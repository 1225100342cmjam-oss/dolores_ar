// ═══════════════════════════════════════════════════════════════════
// RONDA 5 · Ciclo 5.2 · 🟢 VERDE: pasaporte turístico (gamificación)
// ═══════════════════════════════════════════════════════════════════
import 'lugar.dart';

/// Ganas un sello al llegar a menos de 40 m de un lugar.
/// ¿Por qué 40 y no 5? El GPS de un teléfono tiene 5 a 20 m de error.
class Pasaporte {
  static const double radioSello = 40;

  /// Solo guardamos ids (privacidad: nunca coordenadas exactas del usuario).
  final Set<String> _visitados = {};

  /// Devuelve true SOLO la primera vez que se gana el sello de ese lugar
  /// (Set.add devuelve false si el elemento ya existía).
  bool registrarSiCerca(Lugar lugar, double distanciaMetros) {
    if (distanciaMetros > radioSello) return false;
    return _visitados.add(lugar.id);
  }

  bool visitado(String id) => _visitados.contains(id);
  int get total => _visitados.length;
  double progreso(int totalLugares) =>
      totalLugares == 0 ? 0 : total / totalLugares;
}
