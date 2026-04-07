# Como ejecutar Sender API

## Flujo web local

Este es el flujo que debes usar si quieres probar la app en navegador y hacer que el boton realmente envie la senal.

### Terminal 1

```bash
cd C:\PROYECTOS\Sender_API
python tools/sender_bridge.py
```

Debes ver algo parecido a:

```text
Sender bridge escuchando en http://127.0.0.1:8787
Reenviando POST /events hacia https://alarma-api.onrender.com/events
```

### Terminal 2

```bash
cd C:\PROYECTOS\Sender_API
flutter run -d chrome
```

### Luego en la app

- Espera a que se abra Chrome.
- No necesitas rellenar nada.
- Pulsa `Enviar senal`.

## Flujo Windows

```bash
cd C:\PROYECTOS\Sender_API
flutter run -d windows
```

## Que NO necesitas hacer

- No necesitas abrir manualmente un puerto fijo del sender.
- No necesitas usar `python -m http.server` para probar el flujo normal.
- No necesitas editar el payload si solo quieres disparar la senal por defecto.

## Payload por defecto

```json
{
  "event_type": "slot_available",
  "message": "Cupo disponible",
  "alarm_type": "soft"
}
```
