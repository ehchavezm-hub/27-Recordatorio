# Recordatorios, Nivel 1

App en Flutter. Los datos se guardan solo en el equipo, sin cuenta y sin nube.

## Cómo usarla

Se necesita Flutter 3.50 o posterior. Desde esta carpeta:

```bash
flutter pub get
```

```bash
flutter run -d chrome
```

Pruebas y versiones compiladas:

```bash
flutter test
```

```bash
flutter build web --release --no-web-resources-cdn
```

```bash
flutter build linux --release
```

```bash
flutter build apk --release
```

Si se cambian las tablas de `lib/datos/db.dart`:

```bash
dart run build_runner build
```

## Carpetas

- `lib/datos`: base de datos y operaciones
- `lib/dominio`: fechas, repetición, horario silencioso, sugerencias y exportación
- `lib/servicios`: avisos y estado de la app
- `lib/ui`: pantallas
- `test`: pruebas

## Qué está verificado

- Pruebas automáticas: 17 pasan y el análisis no reporta problemas
- Web: compila; en Chromium se crearon recordatorios, con ancho de computadora y de teléfono, y siguieron ahí al recargar
- Linux: compila, arranca y crea su base de datos
- Android: compila el archivo APK, firmado con la clave de pruebas; no se ha probado en un teléfono ni emulador
- iPhone: compila en GitHub Actions (`.github/workflows/iphone.yml`) y deja un archivo `.ipa` sin firmar; no se ha instalado ni probado en un teléfono
- Windows y Mac: no se han compilado ni probado
- Avisos del sistema: no se han probado en ningún equipo

## Estado por punto del alcance

| Punto | Estado |
|---|---|
| 1.2 a 1.4 Preferencias, zona y borrar datos | Hecho |
| 2.1 a 2.4 y 2.6 Recordatorio, estados, prioridad, subtareas, duplicar | Hecho |
| 2.5 Adjuntos | Hecho, hasta 5 MB cada uno; elegir archivo no probado en un equipo |
| 2.7 y 2.8 Alarma urgente | Parcial: ignora el horario silencioso de la app; no garantiza sonar con el equipo en silencio o en Concentración |
| 3.1 a 3.4 Repetición e incumplidas | Hecho |
| 4.1 a 4.5 Categorías, etiquetas, listas, plantillas, orden | Hecho |
| 5.1 Aviso dentro de la app | Hecho |
| 5.2 Notificaciones | Programado, sin probar; en web y Linux solo con la app abierta |
| 5.4 y 5.5 Posponer y horario silencioso | Hecho |
| 5.6 Reloj | Falta |
| 6.1 a 6.3 Widgets, centro de control, botón de acción | Falta |
| 7.1 a 7.4 Vistas, búsqueda, filtros, tema claro | Hecho |
| 8.1 y 8.2 Calendario del equipo | Falta; solo hay exportación .ics |
| 9.1 Avisos por ubicación | Falta |
| 10.1 Papelera de 30 días | Hecho |
| 11.1 Importar desde Google Keep y Apple | Falta |
| 11.2 y 11.5 Exportar y copia de seguridad | Hecho; guardar y abrir archivos no probado en un equipo |
| 11.3 Sin conexión | Apps instaladas: no usan red; web: no verificado |
| 12.1 a 12.3 Accesibilidad | Parcial: etiquetas y tamaño de texto; sin probar con lector de pantalla |
| 13.1 Sugerencias | Parcial: sugiere categoría por palabras del título; no agrupa |

## Decisiones tomadas al programar

- Los adjuntos se guardan dentro de la base de datos, no en una carpeta aparte, para que funcionen también en web
- El texto de las tareas de las plantillas Viaje y Mudanza es una propuesta y se puede cambiar
- Colores del sistema: la paleta "Papel y tinta"; letra Figtree sin negritas

## Archivos de terceros

- `assets/fuentes/Figtree.ttf`: licencia OFL (ver `assets/fuentes/OFL.txt`)
- `web/sqlite3.wasm`: sqlite3.dart, versión sqlite3-3.9.5
- `web/drift_worker.js`: drift, versión 2.36.0
