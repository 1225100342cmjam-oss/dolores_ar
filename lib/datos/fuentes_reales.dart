// ═══════════════════════════════════════════════════════════════════
// RONDA 6 · Paso 6.3 · Implementaciones REALES (se usan en el teléfono)
// ═══════════════════════════════════════════════════════════════════
import 'package:flutter_compass/flutter_compass.dart';
import 'package:geolocator/geolocator.dart';

import '../dominio/excepciones.dart';
import '../dominio/fuentes.dart';
import '../dominio/geo.dart';

class PosicionGps implements FuentePosicion {
  @override
  Stream<Coordenada> get posiciones async* {
    // Primero: ¿el GPS está encendido? Así el mensaje de error es el correcto.
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw const UbicacionApagadaException();
    }
    // Luego: ¿tenemos permiso? (mínimo privilegio: "mientras se usa la app")
    var permiso = await Geolocator.checkPermission();
    if (permiso == LocationPermission.denied) {
      permiso = await Geolocator.requestPermission();
    }
    if (permiso == LocationPermission.denied ||
        permiso == LocationPermission.deniedForever) {
      throw const PermisoUbicacionException();
    }
    yield* Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.best,
        distanceFilter: 2, // solo avisa si te moviste 2 m o más (ahorra batería)
      ),
    ).map((p) => Coordenada(p.latitude, p.longitude));
  }
}

class BrujulaReal implements FuenteBrujula {
  @override
  Stream<double> get rumbos {
    final eventos = FlutterCompass.events;
    // Sin magnetómetro, events es null: error con nombre propio.
    if (eventos == null) return Stream.error(const SinBrujulaException());
    return eventos
        .where((e) => e.heading != null)
        .map((e) => normalizar360(e.heading!));
  }
}
