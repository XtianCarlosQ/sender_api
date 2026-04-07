# Sender API

Aplicacion emisora en Flutter para enviar eventos a `alarma-api` desde una sola base compartida para web, Windows y Android.

## Objetivo

- Arrancar rapido con una fase web funcional.
- Reusar la misma arquitectura para escritorio y Android.
- Mantener la seguridad real en `alarma-api`, sin sobreingenieria en el cliente.

## Stack real detectado

- Flutter `3.41.6` stable
- Dart `3.11.4`
- Dependencia inicial: `http`

## Payload por defecto

La app arranca con este payload cargado para que solo tengas que pulsar el boton:

```json
{
  "event_type": "slot_available",
  "message": "Cupo disponible",
  "alarm_type": "soft"
}
```

## Endpoint remoto real

- Base URL: `https://alarma-api.onrender.com`
- Endpoint: `POST /events`

## Arquitectura minima

- `lib/core`: configuracion y tema base.
- `lib/features/sender`: pantalla, controlador, modelos y cliente HTTP.
- `lib/shared`: shell visual reutilizable.
- `tools/sender_bridge.py`: puente local para que Flutter web pueda reenviar el JSON al backend sin tocar tu app alarma.

## Como probar la app sender

### Opcion recomendada para web local

1. Abre una terminal en `C:\PROYECTOS\Sender_API`
2. Inicia el puente local:

```bash
python tools/sender_bridge.py
```

3. En otra terminal, inicia la app web:

```bash
flutter run -d chrome
```

4. Espera a que Flutter abra Chrome con una URL local.
5. Pulsa `Enviar senal`.

### Opcion recomendada para Windows

```bash
flutter run -d windows
```

En Windows no necesitas el puente local porque la app no corre dentro del navegador.

## Comandos utiles

```bash
flutter pub get
flutter analyze
flutter test
```

## Documentacion complementaria

- Guia de ejecucion: `docs/RUN_SENDER.md`
- Roadmap: `docs/ROADMAP.md`
- Caso tecnico web/CORS: `docs/WEB_CORS_DEBUG.md`
