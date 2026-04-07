# Debugging web y CORS

## Que pasaba

El sender en Flutter web no lograba completar el `POST /events`, aunque el mismo payload si funcionaba desde PowerShell.

## Por que PowerShell si funciona

PowerShell, `curl` y otros clientes fuera del navegador no aplican la politica de seguridad `Same-Origin Policy` del browser.

## Por que Flutter web falla

Cuando una app web intenta hacer `POST` JSON a otro dominio, el navegador suele enviar primero una solicitud `OPTIONS` de preflight.

En este caso, `alarma-api` respondio:

- status: `400`
- body: `Disallowed CORS origin`

Eso significa que el navegador bloqueo la solicitud antes de entregar una respuesta HTTP util a la app Flutter.

## Que debe corregirse en backend

`alarma-api` debe permitir el origen de la app web en su configuracion CORS y responder correctamente al preflight `OPTIONS`.

Ejemplo conceptual en FastAPI:

```python
from fastapi.middleware.cors import CORSMiddleware

app.add_middleware(
    CORSMiddleware,
    allow_origins=[
        "http://localhost:4100",
        "http://localhost:3000",
        "http://127.0.0.1:4100",
        "https://tu-sender-web.onrender.com",
    ],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)
```

## Que se corrigio en esta app

- Se mejoro el mensaje de error para explicar cuando el fallo es `CORS`.
- Se agrego una pista visual en la UI para diferenciar un problema de backend navegador vs. un problema del payload.

## Lectura clave para aprender

- Si un endpoint funciona en PowerShell pero no en web, sospecha primero de `CORS`.
- Si el navegador muestra `Failed to fetch`, revisa consola y pestaña Network.
- Si aparece `OPTIONS` con `400` o sin `Access-Control-Allow-Origin`, el problema esta en backend o proxy, no en el formulario Flutter.
