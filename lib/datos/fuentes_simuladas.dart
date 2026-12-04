// ═══════════════════════════════════════════════════════════════════
// RONDA 6 · Paso 6.3 · MODO DEMO: practicar en el salón sin GPS ni brújula
// ═══════════════════════════════════════════════════════════════════
import 'dart:async';

import '../dominio/fuentes.dart';
import '../dominio/geo.dart';

/// Te "teletransporta" a un punto fijo.
class PosicionSimulada implements FuentePosicion {
  final Coordenada punto;
  PosicionSimulada(this.punto);

  @override
  Stream<Coordenada> get posiciones => Stream<Coordenada>.value(punto);
}

/// Brújula controlada con un deslizador en pantalla.
class BrujulaSimulada implements FuenteBrujula {
  final _controlador = StreamController<double>.broadcast();
  double _ultimo = 0;

  @override
  Stream<double> get rumbos async* {
    yield _ultimo; // el que se suscribe recibe el valor actual enseguida
    yield* _controlador.stream;
  }

  /// Llamado por el deslizador de la pantalla demo.
  void girar(double grados) {
    _ultimo = grados;
    _controlador.add(grados);
  }

  void cerrar() => _controlador.close();
}
