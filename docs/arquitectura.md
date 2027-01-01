# Arquitectura: app de recordatorios

Propuesta para revisar. Todavía no hay código. Los números entre paréntesis son los ítems del alcance.

## 1. Tecnología propuesta

| Parte | Propuesta | Motivo |
|---|---|---|
| App (web, Android, iOS, escritorio) | Flutter | Un solo código para todas las plataformas (G1) |
| Datos en el dispositivo | SQLite, con la librería Drift | Funciona sin conexión (11.3) |
| Avisos locales | flutter_local_notifications | Cubre Android, iOS, macOS, Linux, Windows y web, con límites en web |
| Partes nativas | Swift y Kotlin | Widgets, centro de control, botón de acción, reloj y alarma urgente |
| Nube (solo Nivel 2) | Supabase, plan gratuito | Base de datos, inicio de sesión, archivos y funciones |
| Push (solo Nivel 2) | Firebase Cloud Messaging, con APNs en iOS | Avisos enviados desde el servidor |
| Correo (solo Nivel 2) | Proveedor de correo por elegir | Supabase no es un servicio de correo masivo |

## 2. Nivel 1: todo en el dispositivo

```
+------------------------------------------------------+
|  Pantallas                                           |
|  Hoy, próximos, vencidos, calendario, lista,         |
|  búsqueda, papelera, ajustes                         |
+------------------------------------------------------+
|  Lógica                                              |
|  Recordatorios | Repetición | Avisos | Organización  |
|  Papelera | Importar, exportar y copia               |
+------------------------------------------------------+
|  Datos locales: base SQLite + carpeta de adjuntos    |
+------------------------------------------------------+
|  Sistema operativo                                   |
|  Notificaciones, alarmas, calendario, ubicación,     |
|  widgets, reloj                                      |
+------------------------------------------------------+
```

No hay servidor ni cuentas. La versión web necesita un hospedaje que entregue la página, pero los datos quedan en el navegador.

### Módulos

| Módulo | Responsabilidad | Ítems |
|---|---|---|
| Recordatorios | Crear, editar, estados, prioridad, subtareas, adjuntos, duplicar | 2.1 a 2.6 |
| Repetición | Calcular la siguiente fecha y registrar incumplimientos | 3.1 a 3.4 |
| Organización | Categorías, etiquetas, listas, plantillas, orden | 4.1 a 4.5 |
| Avisos | Programar, posponer, horario silencioso, alarma urgente | 2.7, 2.8, 5.1, 5.2, 5.4 a 5.6 |
| Acceso rápido | Widgets, control y botón de acción | 6.1 a 6.3 |
| Vistas y búsqueda | Listados, filtros, tema claro | 7.1 a 7.4 |
| Calendario | Leer y escribir en el calendario del equipo | 8.1, 8.2 |
| Ubicación | Avisos al llegar o salir, solo móvil | 9.1 |
| Datos | Papelera, importar, exportar, copia, borrar todo | 1.4, 10.1, 11.1, 11.2, 11.5 |
| Sugerencias | Agrupación con reglas dentro del equipo | 13.1 |

Los ajustes de zona horaria (1.2, 1.3) y la accesibilidad (12.1 a 12.3) afectan a todos los módulos.

## 3. Nivel 2: dispositivo y nube

```
+-----------------------------+        +--------------------------------+
|  App (la del Nivel 1)       |        |  Supabase                      |
|  + inicio de sesión         |<------>|  Autenticación Google y Apple  |
|  + grupos y asignación      |  sync  |  Base de datos PostgreSQL      |
|  + motor de sincronización  |        |  Reglas de acceso por fila     |
|  Base SQLite local          |        |  Archivos adjuntos             |
+-----------------------------+        |  Funciones programadas         |
              ^                        +--------------------------------+
              |                                 |              |
              |            push                 v              v
              +---------------------------  FCM / APNs      Correo
                                            y web push
```

La app sigue leyendo y escribiendo primero en el dispositivo. La nube recibe los cambios cuando hay conexión. Así el Nivel 2 se agrega al Nivel 1 sin rehacerlo.

### Módulos nuevos

| Módulo | Responsabilidad | Ítems |
|---|---|---|
| Cuenta | Inicio de sesión y borrado de cuenta | 1.1, 1.5 |
| Migración | Subir todo lo del Nivel 1 la primera vez | 19.1 |
| Sincronización | Enviar y recibir cambios | 11.4 |
| Grupos | Grupos, miembros, administrador, listas compartidas | 15.1 a 15.3 |
| Compartir y asignar | Permisos, asignación a varias personas, rechazo | 14.1 a 14.3, 16.1 a 16.3 |
| Actividad | Registro de cambios y comentarios | 17.1, 17.2 |
| Avisos del servidor | Push, correo, web cerrada, avisos entre miembros | 5.3, 5.7, 18.1 |

## 4. Modelo de datos

### Desde el Nivel 1

| Tabla | Contenido principal |
|---|---|
| recordatorio | título, descripción, fecha y hora, zona horaria, prioridad, estado, urgente, lista, categoría, orden |
| regla_repeticion | tipo, intervalo, días de la semana |
| ocurrencia | cada fecha de un recordatorio: pendiente, completada o incumplida |
| subtarea | texto, hecha, orden |
| adjunto | nombre, tipo, ruta del archivo |
| categoria | nombre, color, icono |
| etiqueta y recordatorio_etiqueta | etiquetas libres |
| lista y plantilla | listas y plantillas |
| lugar | nombre, coordenadas, radio, al llegar o al salir |
| ajuste | zona horaria, horario silencioso, preferencias |

Cuatro reglas desde el primer día, para que el paso al Nivel 2 no obligue a rehacer la base:

1. Cada registro tiene un identificador único universal (UUID).
2. Cada registro guarda cuándo se modificó.
3. Borrar solo marca la fecha de borrado. La papelera la elimina a los 30 días.
4. Las fechas guardan la hora universal y la zona horaria elegida.

### Se agregan en el Nivel 2

| Tabla | Contenido principal |
|---|---|
| usuario | cuenta y preferencias |
| grupo y miembro | grupos, personas y quién es administrador |
| permiso | ver, editar o administrar, por tarea o lista |
| asignacion | recordatorio, persona, estado: pendiente, rechazada o completada |
| actividad | quién hizo qué y cuándo |
| comentario | texto, autor, fecha |
| dispositivo | identificador para enviar push |

## 5. Cómo funcionan los avisos

1. Al guardar un recordatorio, la app calcula las próximas fechas.
2. Las programa en el sistema operativo del equipo.
3. Al abrir la app, y al completar o posponer, vuelve a programar.
4. En el Nivel 2, el servidor además envía los avisos que vienen de otras personas.

iOS admite un número limitado de avisos pendientes (64). Por eso se programan solo los más próximos y se renuevan.

## 6. Límites por plataforma

| Función | Android | iOS | Escritorio | Web |
|---|---|---|---|---|
| Aviso con la app cerrada, sin nube | Sí, con permiso de alarmas exactas | Sí | Por comprobar en Windows y Linux | No |
| Alarma urgente en silencio (2.7) | Por comprobar | Con AlarmKit desde iOS 26 | Por comprobar | No |
| Ubicación (9.1) | Sí | Sí | No, según el alcance | No, según el alcance |
| Widgets y acceso rápido (6) | Widgets y ajustes rápidos | Widgets, centro de control, botón de acción | Por comprobar | No |
| Reloj (5.6) | App aparte para Wear OS | App aparte para Apple Watch | No aplica | No aplica |
| Calendario (8) | Calendario del equipo | Calendario del equipo | Por comprobar | Solo exportar .ics |

Calendario: al usar el calendario del equipo, la app no necesita nube propia en el Nivel 1. La sincronización con Google o Apple la hace el sistema con la cuenta que la persona ya tenga. Esto resuelve en móvil la contradicción de 8.2.

## 7. Seguridad

- Nivel 1: los datos no salen del equipo. La copia de seguridad es un archivo que la persona guarda donde quiera; conviene ofrecer protegerlo con contraseña.
- Nivel 2: conexión cifrada, reglas de acceso por fila para que cada quien vea solo lo suyo o lo compartido, y archivos con acceso restringido.

## 8. Límites del plan gratuito de Supabase

Según fuentes consultadas; confirmar en supabase.com/pricing.

| Límite | Valor |
|---|---|
| Base de datos | 500 MB |
| Archivos | 1 GB |
| Usuarios activos al mes | 50 000 |
| Proyectos activos | 2 |
| Pausa por inactividad | Tras 1 semana |

El límite que antes se alcanzaría es el de archivos, por los adjuntos.

## 9. Decisiones que requieren tu aprobación

1. Flutter como tecnología de la app.
2. Supabase para el Nivel 2.
3. Web en el Nivel 1: avisa solo con la app abierta.
4. Si dos personas editan lo mismo sin conexión, gana el último cambio y queda registrado en la actividad.
5. Sugerencias (13.1) con reglas en el equipo, sin un modelo de IA externo.
6. Alarma urgente en iOS solo desde iOS 26.
7. Quien sale de un grupo mantiene lo asignado (14.3): hay que confirmar si además sigue pudiendo verlo.

## Fuentes

- [flutter_local_notifications](https://pub.dev/packages/flutter_local_notifications)
- [Precios de Supabase](https://supabase.com/pricing)
- [MacRumors: alarmas de terceros en iOS 26](https://www.macrumors.com/2025/06/11/ios-26-third-party-alarm-apps/)

Drift, el límite de avisos de iOS, el permiso de alarmas en Android y los widgets vienen de mi conocimiento y no los verifiqué hoy.
