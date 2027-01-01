# Alcance: app de recordatorios multipropósito

Versión 2. Incluye las decisiones tomadas después de construir el Nivel 1. La tecnología y el diseño técnico están en [arquitectura.md](arquitectura.md).

## Definiciones generales

| # | Definición |
|---|---|
| G1 | Plataformas: web, Android, iOS y escritorio. Equipos de uso: iPhone, Android y laptops |
| G2 | Idioma: solo español |
| G3 | Dos niveles: una persona (Nivel 1) y varias personas (Nivel 2). Entre ambos, una etapa intermedia: la misma persona en varios equipos |
| G4 | Todo el proyecto se guarda en https://github.com/ehchavezm-hub/27-Recordatorio |

## Quién la usa

- Nivel 1: varias personas, cada una de forma independiente.
- Nivel 2: varias personas de forma integrada.

## Nivel 1: una persona

Construido sin nube: los datos se guardan en cada dispositivo. El estado de cada punto está en [app/README.md](../app/README.md).

Publicado en:

- Web: https://ehchavezm-hub.github.io/27-Recordatorio/
- Android (APK): https://ehchavezm-hub.github.io/27-Recordatorio/recordatorios.apk
- iPhone (.ipa sin firmar): https://github.com/ehchavezm-hub/27-Recordatorio/releases/download/iphone/recordatorios.ipa

### Cuenta
- 1.2 Zona horaria general y preferencias de notificación
- 1.3 Zona horaria por recordatorio
- 1.4 Borrar todos mis datos

### Recordatorio
- 2.1 Título, descripción, fecha y hora (la hora es obligatoria)
- 2.2 Estado: pendiente, completado, pospuesto, archivado
- 2.3 Prioridad: alta, media, baja
- 2.4 Checklist con subtareas
- 2.5 Adjuntos: imágenes y archivos
- 2.6 Duplicar un recordatorio
- 2.7 Alarma urgente: suena aunque el equipo esté en silencio o en modo Concentración
- 2.8 El horario silencioso puede anularse para las alarmas urgentes

### Repetición
- 3.1 Una vez, diaria, semanal, mensual, anual
- 3.2 Personalizada: cada N días o días concretos de la semana
- 3.3 Al completar una repetición, pasar a la siguiente
- 3.4 Si una repetición no se completa, se registra el incumplimiento

### Organización
- 4.1 Categorías con nombre, color e icono (por ejemplo: salud, trabajo, casa)
- 4.2 Etiquetas libres
- 4.3 Listas para agrupar recordatorios
- 4.4 Plantillas de listas (viaje, mudanza, etc.)
- 4.5 Orden manual: arrastrar para reordenar dentro de una lista

### Notificaciones
- 5.1 Aviso dentro de la app
- 5.2 Notificación en móvil y escritorio, y en navegador con la app abierta
- 5.4 Posponer: 5 min, 1 h, mañana
- 5.5 Horario silencioso configurable
- 5.6 Notificaciones en reloj: Apple Watch y Wear OS

### Acceso rápido (crear sin abrir la app)
- 6.1 Widgets
- 6.2 Control en el centro de control
- 6.3 Botón de acción, si el sistema lo permite

### Vistas y búsqueda
- 7.1 Hoy, próximos, vencidos, calendario y lista
- 7.2 Búsqueda por texto
- 7.3 Filtros por categoría, fecha y estado
- 7.4 La app usa solo tema claro (sin modo oscuro)

### Calendario
- 8.1 Integración con el calendario
- 8.2 Sincronización bidireccional, si es viable

### Ubicación
- 9.1 Aviso al llegar o salir de un lugar guardado (solo móvil)

### Papelera
- 10.1 Recuperar elementos eliminados durante 30 días

### Importar y datos
- 11.1 Importar desde Google Keep y Apple Recordatorios
- 11.2 Exportar a CSV y a calendario (.ics)
- 11.3 Funciona sin conexión
- 11.5 Copia de seguridad en archivo: guardar y restaurar

### Accesibilidad
- 12.1 Compatible con lector de pantalla
- 12.2 Tamaño de texto ajustable
- 12.3 Contraste suficiente

### Inteligencia artificial
- 13.1 Sugerencias automáticas o agrupación inteligente

## Etapa intermedia: la misma persona en varios equipos

Decidida, todavía sin programar. El diseño está por aprobar.

### Requisitos
- Los mismos recordatorios en el iPhone, el teléfono Android, la laptop de la empresa y la laptop personal
- Avisos en todos los equipos
- Usar las mínimas herramientas posibles, sin servidor propio
- Opciones gratuitas

### Puntos que se adelantan del Nivel 2
- 1.1 Inicio de sesión, en esta etapa solo con Google
- 11.4 Sincronización entre dispositivos y al volver la conexión
- 19.1 Los recordatorios que ya existan en cada equipo se suben y se juntan

### Cómo se cubre

| Necesidad | Solución |
|---|---|
| Datos compartidos | Neon |
| Inicio de sesión | Cuenta de Google, a través de Neon |
| Avisos a la hora | Google Calendar, en un calendario propio "Recordatorios" |
| Adjuntos y copias | Google Drive, en una carpeta oculta de la app. La copia en archivo se mantiene |
| App en iPhone y Android | La web, agregada a la pantalla de inicio |
| App en laptops | La web, en el navegador |

El APK de Android se queda como está: guarda solo en el teléfono y no se sincroniza.

### Cambios frente al Nivel 1
- Los datos salen del dispositivo: quedan en Neon, y en Google Calendar los títulos y descripciones
- 2.7 y 2.8: con Google Calendar no se consigue la alarma que suena con el iPhone en silencio
- 5.5: Calendar no permite un aviso mudo según la hora; falta decidir cómo tratar el horario silencioso
- Solo podrán usar la app los correos autorizados

### Por decidir
- Horario silencioso: crear esos eventos sin aviso, o avisar igual
- Qué correos, además del propio, pueden usar la app
- Aprobar el diseño para empezar por la prueba inicial

## Nivel 2: varias personas

Con nube: se buscarán opciones gratuitas. Los datos seguirían en Neon; falta definir con qué se envían los avisos entre personas y el correo.

Incluye todo el Nivel 1 y la etapa intermedia, más:

### Funciones que requieren nube
- 1.1 Inicio de sesión con Apple (el de Google se adelanta a la etapa intermedia)
- 1.5 Borrar cuenta y todos sus datos
- 5.7 Notificación en navegador con la app cerrada
- 5.3 Correo electrónico

### Paso del Nivel 1 al Nivel 2
- 19.1 Quien pasa al Nivel 2 se lleva todos sus recordatorios (se resuelve en la etapa intermedia)

### Asignación (lo más importante)
- 14.1 Asignar un recordatorio a una o varias personas del grupo a la vez
- 14.2 La persona asignada puede rechazar
- 14.3 Si alguien sale del grupo, lo que tenía asignado no cambia

### Grupos o familias
- 15.1 Crear grupos con miembros
- 15.2 Listas compartidas por grupo
- 15.3 Un administrador (una persona del grupo) que invita y quita miembros

### Compartir
- 16.1 Compartir un recordatorio o una lista con otra cuenta
- 16.2 Permisos sobre cada tarea: ver, editar, administrar
- 16.3 Ver quién completó un recordatorio compartido

### Actividad
- 17.1 Registro de cambios: quién editó, completó o borró algo
- 17.2 Comentarios en un recordatorio compartido

### Notificaciones compartidas
- 18.1 Avisar a otros miembros cuando se les asigna o completa algo

## Diseño y uso

- Tema claro, nunca oscuro
- Letra Figtree, sin negritas salvo que sea imprescindible
- Usar los colores de la paleta en toda la app, que se vea viva
- Tamaños de letra adecuados para teléfono y parejos entre sí
- Lista y etiquetas en un combo, con opción de agregar y editar
- Ejemplos claros de categoría, lista y etiqueta para quien usa la app
- Cada prioridad con su color
- Plantillas disponibles: Viaje y Mudanza
- Pendiente: que el enlace de la app no muestre el nombre de su autor

## Diseño: paleta de colores de la app (Paleta 01, "Papel y tinta", clara)

| Uso | Código | Muestra |
|---|---|---|
| Fondo | #FFFFFF | ![#FFFFFF](data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAEAAAAAUCAIAAACyFKxoAAAANElEQVR4nO3PAQkAAAjEQPtXMpzaYrzsYAFWHa6uieUAzQGaAzQHaA7QHKA5QHOA9mUg2gIWgm8j6KjHSgAAAABJRU5ErkJggg==) |
| Texto | #141414 | ![#141414](data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAEAAAAAUCAIAAACyFKxoAAAANUlEQVR4nO3PAQkAAAjEQEPYv4jltMV42cECrCZcXR3LAZoDNAdoDtAcoDlAc4DmAO3LQLQFiPJtE1h5gDcAAAAASUVORK5CYII=) |
| Secundario | #6B7078 | ![#6B7078](data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAEAAAAAUCAIAAACyFKxoAAAAOUlEQVR4nO3PQQ0AMAzDwPLdZ89yG7mOhZXK0QWA64Wv/s/tUAbQDKAZQDOAZgDNAJoBNANoWwKiN+pLLaLfs32WAAAAAElFTkSuQmCC) |
| Acento | #A65E3A | ![#A65E3A](data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAEAAAAAUCAIAAACyFKxoAAAAOklEQVR4nO3PAQ0AMAzDsOE6mMMbiZPbWUSdUrkAUi989d/3hDKAZgDNAJoBNANoBtAMoBlA2xIQvQGj/9IHQtbjGgAAAABJRU5ErkJggg==) |
| Serie 1 (datos y gráficos) | #2F4858 | ![#2F4858](data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAEAAAAAUCAIAAACyFKxoAAAAOklEQVR4nO3PAQ0AMAzDsDE6jUMY15PbWUSdUrkAUi989X9uhzKAZgDNAJoBNANoBtAMoBlA2xIQvQEvnu4FW2S7UAAAAABJRU5ErkJggg==) |
| Serie 2 | #A65E3A | ![#A65E3A](data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAEAAAAAUCAIAAACyFKxoAAAAOklEQVR4nO3PAQ0AMAzDsOE6mMMbiZPbWUSdUrkAUi989d/3hDKAZgDNAJoBNANoBtAMoBlA2xIQvQGj/9IHQtbjGgAAAABJRU5ErkJggg==) |
| Serie 3 | #7A8B6F | ![#7A8B6F](data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAEAAAAAUCAIAAACyFKxoAAAAOklEQVR4nO3PQQ0AMAzDwDLefxQKaeQ6FlYqRxcArhe++r99QhlAM4BmAM0AmgE0A2gG0AygbQmI3gAjJb1+H66NlQAAAABJRU5ErkJggg==) |
| Serie 4 | #C9A45C | ![#C9A45C](data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAEAAAAAUCAIAAACyFKxoAAAAOklEQVR4nO3PAQ0AMAzDsAE9vLMYgrPaWUSdUrkAUh2++n/3hDKAZgDNAJoBNANoBtAMoBlA2xIQvQEFqTAo4m3QdAAAAABJRU5ErkJggg==) |

## Medidas de éxito (aprobadas)

| Nivel | Qué se revisa | Meta |
|---|---|---|
| 1 | Los avisos suenan a su hora | Todos |
| 1 | Crear un recordatorio es rápido | Menos de 10 segundos |
| 1 | Las personas la siguen usando | 7 de cada 10 después de un mes |
| 2 | Las tareas asignadas se hacen a tiempo | 8 de cada 10 |
| 2 | La persona asignada recibe el aviso | Todas |

## Decisión sobre los datos

- Nivel 1: sin nube.
- Etapa intermedia: Neon para los datos; Google para el inicio de sesión, los avisos y los archivos.
- Nivel 2: con nube, buscando opciones gratuitas.

## Viabilidad por verificar

| Ítem | Duda |
|---|---|
| 13.1 | No se ha comprobado que funcione sin nube; si no, pasa al Nivel 2 |
| 2.7, 2.8 | Depende de permisos de cada sistema; en web o escritorio puede no ser posible |
| 5.6, 6.1 a 6.3, 9.1 | Dependen del dispositivo y probablemente requieran apps nativas |
| 8.2 | Sin verificar |
| 11.1 | No se ha comprobado qué permiten exportar Google Keep y Apple Recordatorios |
| Etapa intermedia | Que la laptop de la empresa permita Neon, Google y las cuentas personales |
| Etapa intermedia | Que el inicio de sesión y el permiso de Google funcionen en la web instalada en el iPhone y en Android |
