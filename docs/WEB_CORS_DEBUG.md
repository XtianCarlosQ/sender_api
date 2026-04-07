# Debugging web y CORS

## Que pasaba

El sender en Flutter web no lograba completar el `POST /events`, aunque el mismo payload si funcionaba desde PowerShell.

## Por que PowerShell si funciona

PowerShell, `curl` y otros clientes fuera del navegador no aplican la politica de seguridad `Same-Origin Policy` del browser.

## Por que Flutter web falla directo contra la API

Cuando una app web intenta hacer `POST` JSON a otro dominio, el navegador suele enviar primero una solicitud `OPTIONS` de preflight.

En este caso, `alarma-api` respondio:

- status: `400`
- body: `Disallowed CORS origin`

Eso significa que el navegador bloqueo la solicitud antes de entregar una respuesta HTTP util a la app Flutter.

## Solucion aplicada sin tocar tu app alarma

En vez de modificar `alarma-api`, la app web usa un puente local:

- Flutter web envia el JSON a `http://127.0.0.1:8787/events`
- `tools/sender_bridge.py` recibe ese JSON localmente
- el puente reenvia el mismo cuerpo JSON a `https://alarma-api.onrender.com/events`

Asi mantienes intacta tu app alarma y, al mismo tiempo, haces que el boton de la app sender funcione en entorno web local.

## Como arrancar el puente

```bash
cd C:\PROYECTOS\Sender_API
python tools/sender_bridge.py
```

## Lectura clave para aprender

- Si un endpoint funciona en PowerShell pero no en web, sospecha primero de `CORS`.
- Si el navegador muestra `Failed to fetch`, revisa consola y pestaña Network.
- Si aparece `OPTIONS` con `400` o sin `Access-Control-Allow-Origin`, el problema esta en backend o proxy, no en el formulario Flutter.
- Un proxy local controlado por ti es una forma valida de probar web sin tocar el backend original.
