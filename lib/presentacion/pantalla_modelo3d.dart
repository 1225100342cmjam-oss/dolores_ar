// ═══════════════════════════════════════════════════════════════════
// RONDA 8 · Paso 8.1 · RA de superficie: modelo 3D en tu espacio
// ═══════════════════════════════════════════════════════════════════
import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

/// El visitante coloca un modelo 3D sobre el piso o una mesa.
/// Android: Scene Viewer (ARCore). iPhone: Quick Look (necesita .usdz).
class PantallaModelo3D extends StatelessWidget {
  /// Modelo de práctica (astronauta), se descarga de internet cada vez.
  /// Para tu app final usa TU modelo: guárdalo en assets/modelos/campana.glb,
  /// decláralo en pubspec.yaml (flutter: assets:) y usa
  /// src: 'assets/modelos/campana.glb'. Para iPhone agrega iosSrc con el .usdz.
  static const modeloDePractica =
      'https://modelviewer.dev/shared-assets/models/Astronaut.glb';

  const PantallaModelo3D({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Modelo 3D en tu espacio')),
      body: const ModelViewer(
        src: modeloDePractica, // archivo .glb (el "JPG" de los modelos 3D)
        alt: 'Modelo 3D de práctica',
        ar: true, // activa el botón de realidad aumentada
        arModes: ['scene-viewer', 'webxr', 'quick-look'], // Android / web / iPhone
        autoRotate: true, // gira solo antes de lanzar la RA
        cameraControls: true, // el usuario lo gira con el dedo
      ),
    );
  }
}
