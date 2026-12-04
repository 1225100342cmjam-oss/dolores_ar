#!/usr/bin/env python3
"""RONDA 0 · Paso 0.3 · Agrega los permisos al AndroidManifest.xml.
Uso (después de `flutter create .`):  python3 tools/configurar_android.py
Es seguro ejecutarlo varias veces: no duplica líneas."""
import pathlib, sys

RUTA = pathlib.Path("android/app/src/main/AndroidManifest.xml")
LINEAS = [
    '<uses-permission android:name="android.permission.INTERNET"/>',
    '<uses-permission android:name="android.permission.CAMERA"/>',
    '<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>',
    '<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>',
    '<uses-feature android:name="android.hardware.camera" android:required="false"/>',
]
if not RUTA.exists():
    sys.exit("No encuentro %s. Ejecuta primero: flutter create ." % RUTA)
t = RUTA.read_text(encoding="utf-8")
nuevas = [l for l in LINEAS if l not in t]
if nuevas:
    t = t.replace("<application", "\n    ".join(nuevas) + "\n    <application", 1)
    RUTA.write_text(t, encoding="utf-8")
print("Permisos agregados:" if nuevas else "Todo estaba listo.", *nuevas, sep="\n  ")
print("\nRecuerda: minSdk debe ser 21 o más (24 recomendado para AR) en android/app/build.gradle(.kts).")
