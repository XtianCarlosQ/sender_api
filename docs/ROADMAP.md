# Roadmap

## Vision general

Sender API nace como una app Flutter emisora para integrarse con `alarma-api` y convivir con `alarma-web`, priorizando rapidez de validacion en web y una evolucion ordenada hacia Windows, Android y seguridad real.

## Fase 1 - App web

- Formulario con `event_type`, `message` y `alarm_type`.
- Boton `Enviar evento`.
- Presets `urgente` y `suave`.
- Visualizacion de `loading`, `status code`, `body` y errores.
- `baseUrl` fija en codigo para reducir friccion inicial.

## Fase 2 - Web + Windows + UI pro

- Soporte Windows.
- Switch light/dark.
- Glassmorphism azul.
- Acentos neon.
- Hover states.
- Mejor responsive desktop/mobile.
- Guardar el ultimo payload enviado.
- Visualizar que dispositivos tienen la app alarma escuchando mediante un mapeo o panel de estado.

## Fase 3 - Android

- Compilar APK.
- Ajustar espaciado tactil.
- Guardar configuracion local.
- Reusar toda la logica de envio existente.

## Fase 4 - Seguridad

- Proteger `alarma-api` desde backend.
- Pedir token o credenciales al sender.
- Guardar token localmente.
- Enviar `Authorization: Bearer <token>`.

## Riesgos tecnicos ya detectados

- `alarma-api` puede despertar lento o responder `503` en Render.
- La fase web depende de `CORS` correcto en backend.
- La visualizacion de dispositivos en fase 2 requerira una fuente de verdad clara, idealmente un endpoint o canal en tiempo real desde backend.
