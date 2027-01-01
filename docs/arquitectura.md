# Arquitectura detallada: app de recordatorios

Versión 2. Reemplaza a la anterior, que usaba Supabase. Es el diseño para revisar: la sincronización y los avisos por Calendar todavía no están programados.

## 1. Objetivo y alcance

Los mismos recordatorios en el iPhone, el teléfono Android, la laptop de la empresa y la laptop personal, con avisos en todos.

Entra en esta etapa: lo ya construido del Nivel 1, más inicio de sesión, sincronización, adjuntos y copias en Drive y avisos por Google Calendar. Con esto se adelantan los ítems 1.1 (solo Google), 11.4 y 19.1 del Nivel 2.

Queda para después: grupos, asignación, compartir, comentarios, actividad y correo.

Decisiones tomadas: Google y Neon, con las mínimas herramientas posibles y sin servidor propio.

## 2. Piezas

| Pieza | Para qué sirve |
|---|---|
| App en Flutter (la actual) | Pantallas, lógica y copia local de los datos |
| GitHub Pages | Publica la web, como hoy |
| Neon: base PostgreSQL | Datos compartidos entre equipos |
| Neon: Data API | La app lee y guarda por internet sin servidor propio |
| Neon: inicio de sesión | Entrar con la cuenta de Google |
| Google Drive | Archivos adjuntos y copias |
| Google Calendar | Avisos a la hora, con la app cerrada |

Cuentas que administras: Neon y Google, además de GitHub que ya usas.

```
   iPhone        Android        Laptop empresa     Laptop personal
     |              |                 |                   |
     +--------------+--------+--------+-------------------+
                           |
                App web (GitHub Pages)
             copia local en cada equipo
                           |
          +----------------+------------------+
          |                                   |
   Neon                                Google
   - inicio de sesión                  - Calendar: avisos
     (con tu cuenta de Google)         - Drive: adjuntos y copias
   - Data API con reglas de acceso
   - PostgreSQL: los datos
```

## 3. Cómo se usa en cada equipo

| Equipo | App | Avisos |
|---|---|---|
| iPhone | Web agregada a la pantalla de inicio | App Google Calendar instalada, con notificaciones permitidas |
| Android | Web agregada a la pantalla de inicio, desde Chrome | App Google Calendar, con notificaciones permitidas |
| Laptops | Web en el navegador | Google Calendar abierto en el navegador, con notificaciones permitidas |

En Android se usa la web, no el APK. El APK actual sigue guardando solo en el teléfono y no se sincroniza. Si ya anotaste algo en él, se pasa a la web con la copia de seguridad en archivo.

## 4. Inicio de sesión y permisos de Google

Son dos pasos distintos, y los dos usan tu cuenta de Google.

1. Entrar: Neon reconoce quién eres y entrega una credencial temporal para leer y guardar tus datos.
2. Conectar Google: das permiso para Calendar y Drive. Esa credencial dura poco (alrededor de una hora) y se renueva con un toque dentro de la app.

Permisos que pide la app, ambos limitados a lo que ella misma crea:

| Permiso | Qué permite |
|---|---|
| calendar.app.created | Crear un calendario propio "Recordatorios" y manejar sus eventos |
| drive.appdata | Usar una carpeta oculta, propia de la app. No ve tus demás archivos |

Consecuencia: si la credencial venció, los cambios se guardan en Neon igual, pero el calendario se actualiza cuando tocas "Conectar con Google". La app mostrará cuántos avisos faltan actualizar. Los avisos ya creados siguen llegando.

## 5. Datos

### 5.1 En cada equipo

Se mantiene la base local actual. La app lee y escribe primero ahí, así funciona sin conexión. Se agregan:

| Tabla | Contenido |
|---|---|
| cambios_pendientes | Qué registro falta enviar a Neon |
| estado_sincronizacion | Hasta dónde se recibió y cuándo |

### 5.2 En Neon

| Tabla | Contenido principal |
|---|---|
| recordatorios | título, descripción, fecha, inicio, zona, prioridad, estado, urgente, repetición, pospuesto, categoría, lista, orden |
| ocurrencias | recordatorio, fecha, completada o incumplida |
| subtareas | recordatorio, texto, hecha, orden |
| adjuntos | recordatorio, nombre, identificador del archivo en Drive |
| categorias | nombre, color, icono |
| etiquetas y etiquetas_de_recordatorio | nombre y relación |
| listas | nombre |
| ajustes | horario silencioso y preferencias comunes |
| eventos_calendario | recordatorio, identificador del evento, versión ya enviada |
| personas_permitidas | correos que pueden usar la app |

Todas las tablas de datos llevan además: identificador único, usuario dueño, fecha de modificación, fecha de borrado y número de cambio que asigna la base.

El contenido de los adjuntos no se guarda en Neon, para no gastar su espacio.

## 6. Seguridad

- Cada tabla tiene reglas de acceso por fila: solo se ve y se cambia lo propio. Una tabla sin reglas queda expuesta, así que habrá una prueba que lo verifique con dos cuentas.
- Solo pueden usar la app los correos de personas_permitidas. Sin esto, cualquiera con cuenta de Google podría ocupar tu cuota.
- El repositorio es público. La dirección de la Data API, la del inicio de sesión y el ID de cliente de Google se verán en la app, y está previsto que así sea. La cadena de conexión, las contraseñas y el secreto de cliente nunca van al repositorio ni a la app.
- La Data API aceptará pedidos del navegador solo desde la dirección de la web publicada.
- Tus recordatorios saldrán del equipo: quedan en Neon, y en Google Calendar sus títulos y descripciones.

## 7. Sincronización

Cuándo: al abrir la app, al volver a ella, después de cada cambio y al recuperar la conexión. No se consulta todo el tiempo, para no gastar horas de cómputo de Neon.

Orden:

1. Enviar los cambios pendientes.
2. Recibir lo que tenga un número de cambio mayor al último recibido, con un pequeño margen para no saltarse nada.
3. Aplicar en la base local.
4. Actualizar el calendario, si hay credencial de Google.

Conflictos: si el mismo recordatorio cambió en dos equipos, gana la modificación más reciente según la hora del equipo. Una más antigua que llega tarde se descarta.

Borrados: hoy la app elimina filas en varios casos (vaciar la papelera, quitar categorías, listas, etiquetas y adjuntos, y editar un recordatorio). Se cambiará para marcarlas como borradas, porque si no, otro equipo las volvería a subir. Pasados los 30 días de la papelera se limpia el contenido y queda solo la marca.

Primera vez: lo que ya tengas en cada equipo se sube y se junta. Las categorías, listas y etiquetas con el mismo nombre se unen para no duplicarse. Antes, la app ofrecerá guardar una copia.

## 8. Avisos con Google Calendar

La app crea un calendario aparte llamado "Recordatorios". Cada recordatorio pendiente es un evento con aviso.

| En la app | En el calendario |
|---|---|
| Crear o editar | Crear o cambiar el evento |
| Completar sin repetición | Quitar el evento |
| Completar con repetición | Mover la serie a la siguiente fecha |
| Posponer | Mover el aviso a la nueva hora |
| Enviar a la papelera | Quitar el evento |
| Restaurar | Crearlo de nuevo |

Repeticiones: van como series del propio Calendar, así siguen avisando aunque no abras la app.

| Repetición | Serie en Calendar |
|---|---|
| Cada día, semana o año | Diaria, semanal o anual |
| Cada mes | Mensual. Si el día no existe, como el 31 de febrero, usa el último del mes |
| Cada N días | Diaria con intervalo N |
| Días de la semana | Semanal en esos días |

Identificadores: el de cada evento se calcula a partir del recordatorio, para que dos equipos no creen dos veces el mismo.

Horario silencioso: hoy la app avisa sin sonido. En un evento de Calendar no se puede pedir un aviso mudo. Propuesta: a los recordatorios no urgentes dentro de ese horario se les crea el evento sin aviso.

Límite: la alarma urgente que suena con el iPhone en silencio no se consigue por este medio.

En la web se desactivan los avisos propios de la app cuando Calendar está conectado, para no recibir dos.

## 9. Adjuntos y copias

- Al adjuntar, el archivo se guarda en el equipo y luego se sube a la carpeta oculta de Drive.
- Los otros equipos lo descargan cuando se abre.
- Al borrarlo, se elimina de Drive pasado el plazo de la papelera.
- La copia de seguridad en archivo que ya existe se mantiene. Se agrega una copia en Drive.
- La carpeta oculta no se ve en tu Drive y puede borrarse si quitas la app de tu cuenta. Por eso conviene seguir guardando la copia en archivo.

## 10. Límites del plan gratuito de Neon

| Límite | Valor |
|---|---|
| Proyectos | 100 |
| Almacenamiento | 1 GB por proyecto |
| Cómputo | 100 horas-CU al mes por proyecto |
| Tráfico de salida | 5 GB por proyecto al mes |
| Reposo | Tras 5 minutos sin uso; la primera consulta después tarda más |

Como la app trabaja sobre la copia local, ese despertar no detiene las pantallas.

## 11. Riesgos y cosas sin probar

| Riesgo | Qué pasa si falla | Alternativa |
|---|---|---|
| La laptop de la empresa bloquea Neon o Google | No sincroniza ahí | Confirmarlo antes de construir |
| Safari del iPhone bloquea la sesión de Neon, que está en otro dominio | No se mantiene la sesión en el iPhone | Usar la credencial de Google directamente en la Data API, también por probar |
| La ventana de permiso de Google no abre en la web instalada en el iPhone | No se conecta Calendar ahí | Conectar desde Safari o desde una laptop |
| La conexión de Flutter con Neon requiere trabajo propio | Más programación | Llamar a sus direcciones web o usar su librería de JavaScript |
| La política de la empresa no permite cuentas personales | No se usa en esa laptop | Usar el teléfono |

## 12. Orden de trabajo

| Fase | Contenido | Se da por buena cuando |
|---|---|---|
| 0. Prueba | Entrar con Google, guardar un recordatorio en Neon y crear un evento | Funciona en iPhone, Android y laptops |
| 1. Base | Tablas, reglas de acceso y lista de correos | Una cuenta no puede ver lo de otra |
| 2. Sincronización | Envío, recepción, borrados y primera subida | Un cambio hecho en un equipo aparece en los otros, también tras estar sin conexión |
| 3. Avisos | Calendario propio y repeticiones | Llega el aviso al iPhone con la app cerrada |
| 4. Drive | Adjuntos y copias | Un adjunto se abre en otro equipo |
| 5. Publicación | Web actualizada y guía de instalación | Todos los equipos usan la versión nueva |

La fase 0 decide si el diseño sirve. Si falla, se ajusta antes de seguir.

## 13. Lo que harás tú

1. Crear un proyecto en Neon solo para esta app y activar la Data API y el inicio de sesión.
2. Ejecutar en el editor SQL de Neon los archivos que yo prepare.
3. Crear un proyecto en Google Cloud, activar Calendar y Drive, crear el ID de cliente web y agregar los usuarios de prueba.
4. En el iPhone y en Android, tener Google Calendar y permitir sus notificaciones.

Te daré cada paso en su momento. No envíes contraseñas ni cadenas de conexión por el chat.

## 14. Decisiones pendientes

1. Horario silencioso: crear esos eventos sin aviso, o avisar igual.
2. Personas permitidas: qué correos, además del tuyo.
3. Si apruebas este diseño para empezar por la fase 0.

## Fuentes

- [Neon Data API](https://neon.com/docs/data-api/overview) y [control de acceso](https://neon.com/docs/data-api/access-control)
- [Neon: otros proveedores de identidad](https://neon.com/docs/data-api/custom-authentication-providers)
- [Planes de Neon](https://neon.com/docs/introduction/plans)
- [Permisos de Google Calendar](https://developers.google.com/workspace/calendar/api/auth)
- [Carpeta de la app en Drive](https://developers.google.com/workspace/drive/api/guides/appdata)
- [Credenciales temporales de Google](https://developers.google.com/identity/oauth2/web/guides/use-token-model)

Los límites, la carpeta de Drive y las credenciales vienen de búsquedas en esas páginas; no pude abrirlas completas. El comportamiento en Safari y en la web instalada, y el manejo de las series en Calendar, vienen de mi conocimiento y se comprobarán en las fases 0 y 3.
