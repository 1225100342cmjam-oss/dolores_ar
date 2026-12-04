# Dolores AR

App turística con realidad aumentada para Dolores Hidalgo, desarrollada con TDD.
GPS · Brújula · Cámara · Trigonometría · Modelos 3D · Pasaporte turístico.

## Puesta en marcha

```bash
# 1. Genera las carpetas de plataforma SIN pisar lib/ ni test/
flutter create . --project-name dolores_ar --org mx.edu.utng

# 2. Permisos de Android (cámara, ubicación, internet)
python3 tools/configurar_android.py
#    y en android/app/build.gradle(.kts) pon minSdk en 24

# 3. Dependencias y pruebas (las pruebas NO necesitan GPS ni internet)
flutter pub get
flutter test

# 4. En un teléfono real (la brújula y la cámara no existen en la mayoría de emuladores)
flutter run
```

### iPhone (si usas Mac)
En `ios/Runner/Info.plist` agrega:
```xml
<key>NSCameraUsageDescription</key>
<string>Usamos la cámara para mostrarte los lugares históricos a tu alrededor.</string>
<key>NSLocationWhenInUseUsageDescription</key>
<string>Usamos tu ubicación solo mientras la app está abierta, para saber qué lugares tienes cerca.</string>
```

## Mapa por rondas
| Ronda | Tema | Archivos |
|-------|------|----------|
| 0 | Taller | pubspec.yaml, tools/configurar_android.py |
| 1 | Distancia (Haversine) | dominio/geo.dart, test/ayudas_geo.dart, test/geo_test.dart |
| 2 | Rumbo y ángulos | dominio/geo.dart, test/geo_test.dart |
| 3 | Campo de visión + lugares | dominio/geo.dart, lugar.dart, catalogo.dart |
| 4 | Motor de RA | dominio/motor_ar.dart, test/motor_ar_test.dart |
| 5 | Pasaporte | dominio/pasaporte.dart, test/pasaporte_test.dart |
| 6 | Fuentes y ViewModel | dominio/fuentes.dart, excepciones.dart, datos/*, presentacion/ar_viewmodel.dart, test/ar_viewmodel_test.dart |
| 7 | Pantalla de RA | fondo_camara.dart, pantalla_ar.dart, pantalla_inicio.dart, main.dart |
| 8 | Modelo 3D | presentacion/pantalla_modelo3d.dart |
| 9 | Campo, privacidad, seguridad | catalogo.dart (calibrar), aviso en pantalla_inicio.dart |

## Modo demo
"Modo demo (salón de clases)" te teletransporta a la Plaza Principal y el
deslizador hace de brújula: no necesitas estar en Dolores Hidalgo.
