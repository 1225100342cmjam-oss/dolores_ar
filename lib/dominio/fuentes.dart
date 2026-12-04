// ═══════════════════════════════════════════════════════════════════
// RONDA 6 · Contratos (el "enchufe de dos clavijas")
// ═══════════════════════════════════════════════════════════════════
import 'geo.dart';

/// El resto de la app NO sabe si la posición viene del GPS real, de un
/// simulador o de una prueba. Esa ignorancia permite probar y hacer demos.
///   FuentePosicion → PosicionGps (teléfono) · PosicionSimulada (demo)
///                    · PosicionFalsa (pruebas)
abstract class FuentePosicion {
  Stream<Coordenada> get posiciones;
}

abstract class FuenteBrujula {
  /// Rumbo en grados (0 = norte).
  Stream<double> get rumbos;
}
