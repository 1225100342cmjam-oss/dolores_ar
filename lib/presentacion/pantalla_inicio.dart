// ═══════════════════════════════════════════════════════════════════
// RONDA 7 · Paso 7.3 · Inicio con modo demo
// (También incluye el aviso de seguridad física de la Ronda 9.5)
// ═══════════════════════════════════════════════════════════════════
import 'package:flutter/material.dart';

import '../datos/fuentes_reales.dart';
import '../datos/fuentes_simuladas.dart';
import '../dominio/catalogo.dart';
import '../dominio/geo.dart';
import '../dominio/pasaporte.dart';
import 'ar_viewmodel.dart';
import 'pantalla_ar.dart';
import 'pantalla_modelo3d.dart';

class PantallaInicio extends StatefulWidget {
  final Pasaporte pasaporte;
  const PantallaInicio({super.key, required this.pasaporte});

  @override
  State<PantallaInicio> createState() => _PantallaInicioState();
}

class _PantallaInicioState extends State<PantallaInicio> {
  Pasaporte get pasaporte => widget.pasaporte;

  /// RONDA 9.5 · Seguridad física: la RA invita a caminar mirando la pantalla.
  Future<void> _avisoSeguridad() => showDialog<void>(
        context: context,
        builder: (c) => AlertDialog(
          title: const Text('⚠️ Cuida tu paso'),
          content: const Text(
              'Mira a tu alrededor, cuida tu paso y no cruces la calle '
              'viendo el teléfono.'),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(c), child: const Text('Entendido')),
          ],
        ),
      );

  Future<void> _irReal() async {
    await _avisoSeguridad();
    if (!mounted) return;
    await Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => PantallaAr(
          crearVm: () => ArViewModel(
            posicion: PosicionGps(),
            brujula: BrujulaReal(),
            lugares: catalogoDolores,
            pasaporte: pasaporte,
          ),
        ),
      ),
    );
    if (mounted) setState(() {}); // refresca las palomitas al volver
  }

  Future<void> _irDemo() async {
    // Te "teletransporta" a la Plaza Principal para practicar en el salón.
    final brujula = BrujulaSimulada();
    await Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => PantallaAr(
          crearVm: () => ArViewModel(
            posicion: PosicionSimulada(const Coordenada(21.15600, -100.93175)),
            brujula: brujula,
            lugares: catalogoDolores,
            pasaporte: pasaporte,
          ),
          controlesDemo: _DeslizadorRumbo(brujula: brujula),
        ),
      ),
    );
    brujula.cerrar();
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dolores AR')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Text('Descubre Dolores Hidalgo con realidad aumentada',
            style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 8),
        const Text(
            'Apunta tu teléfono y mira qué lugares históricos te rodean.'),
        const SizedBox(height: 20),
        FilledButton.icon(
          onPressed: _irReal,
          icon: const Icon(Icons.explore),
          label: const Text('Explorar con GPS real'),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: _irDemo,
          icon: const Icon(Icons.school),
          label: const Text('Modo demo (salón de clases)'),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                  builder: (_) => const PantallaModelo3D())),
          icon: const Icon(Icons.view_in_ar),
          label: const Text('Modelo 3D en tu espacio'),
        ),
        const SizedBox(height: 24),
        // Alternativa accesible: la lista funciona sin cámara (Ronda 9.5).
        Text('Lugares del recorrido',
            style: Theme.of(context).textTheme.titleMedium),
        for (final l in catalogoDolores)
          ListTile(
            leading: Text(l.emoji, style: const TextStyle(fontSize: 26)),
            title: Text(l.nombre),
            trailing: Icon(
                pasaporte.visitado(l.id) ? Icons.verified : Icons.circle_outlined),
          ),
      ]),
    );
  }
}

/// Deslizador del modo demo: moverlo es como girar sobre tu eje en la plaza.
class _DeslizadorRumbo extends StatefulWidget {
  final BrujulaSimulada brujula;
  const _DeslizadorRumbo({required this.brujula});

  @override
  State<_DeslizadorRumbo> createState() => _DeslizadorRumboState();
}

class _DeslizadorRumboState extends State<_DeslizadorRumbo> {
  double _grados = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black54,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(children: [
        const Text('Gira:', style: TextStyle(color: Colors.white)),
        Expanded(
          child: Slider(
            min: 0,
            max: 359,
            value: _grados,
            onChanged: (g) {
              setState(() => _grados = g);
              widget.brujula.girar(g);
            },
          ),
        ),
        Text('${_grados.round()}°', style: const TextStyle(color: Colors.white)),
      ]),
    );
  }
}
