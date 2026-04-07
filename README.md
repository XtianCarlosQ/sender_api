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

## Payload esperado

```json
{
  "event_type": "string",
  "message": "string",
  "alarm_type": "soft | urgent"
}
```

## Endpoint actual

- Base URL fija: `https://alarma-api.onrender.com`
- Endpoint: `POST /events`

## Arquitectura minima

- `lib/core`: configuracion y tema base.
- `lib/features/sender`: pantalla, controlador, modelos y cliente HTTP.
- `lib/shared`: shell visual reutilizable.

## Fase 1 implementada

- Formulario con `event_type`, `message` y `alarm_type`.
- Boton para enviar evento.
- Presets `Urgente` y `Suave`.
- Panel con `loading`, `status code`, `body` y errores.
- Endpoint fijo en `lib/core/config/app_config.dart`.

## Siguientes fases

El roadmap detallado vive en `docs/ROADMAP.md`.

## Comandos utiles

```bash
flutter pub get
flutter run -d chrome
flutter test
flutter analyze
```

## Nota operativa

Si `alarma-api` responde `503` o hay bloqueo de `CORS`, la UI seguira funcionando pero el envio real dependera de que Render reactive el servicio y permita solicitudes desde web.
