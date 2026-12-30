# Rediseño de Punto Exacto, versión 2

**Este documento reemplaza las secciones 5 y 6 de `REDISENO_UI.md`.** Las secciones 1 (qué se puede tocar), 2 (comportamientos que no cambian), 3 (colores y tipografía) y 4 (responsivo) siguen vigentes. Si hay contradicción, gana este documento.

## 1. Por qué la fase 1 no quedó igual

| Diferencia vista en el teléfono | Causa | Corrección |
|---|---|---|
| La ruta cruza el título | El plano se encogía según el alto del bloque | Nuevo `campus_plan_painter.dart`: siempre ocupa todo el ancho |
| Bloque azul bajo | Su alto dependía del contenido | `HomeHero`: alto fijo de 324 más la barra de estado |
| Esquinas inferiores rectas | No estaba especificado | `HomeHero`: radio de 32 |
| Título partido distinto | Salto de línea automático | `HomeHero`: salto fijo después de "quieres" |
| "Juliaca" sin "Campus" | No estaba especificado | `CampusLabel` |
| Corazón, reloj y punto verde arriba | Se habían dejado para el final | Pasan a la barra inferior en el paso 1 |
| Íconos distintos | Eran los de Material | `PuntoIcons`, los mismos del mockup |
| Separadores cortos | Se usó `Divider` con sangría | `HomeSuggestions` |
| Sin menú inferior | Estaba en la fase 5 | `MainBottomNav`, en el paso 1 |

## 2. Regla nueva: no rediseñes, conecta

Los componentes de `lib/core/widgets/punto/` ya traen las medidas, colores, íconos y textos del mockup. Tu trabajo es **ponerlos en las pantallas y conectarlos** con los providers y acciones que ya existen.

- Usa esos componentes. No escribas una versión propia ni cambies medidas, radios, colores o íconos.
- No uses `Icons.*` en las pantallas rediseñadas si `PuntoIcons` tiene el equivalente.
- No envuelvas los componentes en `Card`, `AppBar`, `Padding` u otros contenedores que agreguen espacio no indicado aquí.
- Si un componente no compila con tu versión de Flutter, corrige solo esa línea y dilo en el resumen.
- Si un dato no existe en el modelo, omite el elemento y dilo. No lo inventes.

| Archivo | Componentes |
|---|---|
| `punto_icons.dart` | `PuntoIcons` |
| `punto_text.dart` | `puntoText(tamaño, altoDeLínea, ...)` |
| `campus_plan_painter.dart` | `CampusPlanPainter` |
| `brand.dart` | `BrandMark`, `AccountButton`, `CampusLabel`, `ChatHeader`, `ScreenHeader`, `PlainIconButton`, `PuntoButton` |
| `home.dart` | `HomeHero`, `HomeSuggestions` |
| `main_nav.dart` | `MainBottomNav`, `MainRail` |
| `chat.dart` | `MessageBubble`, `PlaceBadge`, `PlaceCard`, `ChatOptions`, `DniRequestCard`, `ChatInput` |
| `requests.dart` | `StatusTag`, `RequestCard`, `RequestSummary`, `TimelineEvent` |
| `lists.dart` | `FavoriteCard`, `HistoryGroup`, `HistoryRow`, `EmptyState`, `AccountSheet`, `SheetHandle` |
| `route.dart` | `MapButton`, `DestinationPin`, `RouteSummary`, `RouteStep` |

`test/visual/pantallas_test.dart` contiene **cada pantalla del mockup ya armada con datos de ejemplo**. Úsalo como plantilla de composición: el orden, los márgenes y las separaciones de las pantallas reales deben ser esos.

## 3. Comprobación visual obligatoria

"Compila" no significa "terminado". Un paso termina cuando comparaste las imágenes.

**A. Componentes.** Ejecuta:

```powershell
.\.fvm\flutter_sdk\bin\flutter.bat test --update-goldens test/visual/pantallas_test.dart
```

Abre cada imagen de `test/visual/goldens/` junto a la del mismo nombre en `docs/mockups/`. El mapa del `03` y el fondo del `11` son solo un color liso en la prueba; el resto debe coincidir.

**B. Pantalla real.** Con el teléfono conectado y la app abierta en la pantalla del paso, toma una captura. No uses `>` en PowerShell, porque daña la imagen:

```powershell
$adb = "$env:LOCALAPPDATA\Android\Sdk\platform-tools\adb.exe"
New-Item -ItemType Directory -Force build\ui_check | Out-Null
& $adb shell screencap -p /sdcard/punto_ui.png
& $adb pull /sdcard/punto_ui.png build\ui_check\captura.png
& $adb shell rm /sdcard/punto_ui.png
```

Si `adb` no está ahí o el teléfono no responde, pide la captura al usuario.

**C. Tabla de diferencias.** Abre la captura y el mockup, y entrega esta tabla:

| Elemento | Mockup | Captura | ¿Igual? |
|---|---|---|---|

Revisa: alto y esquinas de los bloques, textos exactos, saltos de línea, íconos, tamaños, márgenes, separadores, colores, sombras y barra inferior. **Corrige todo "No" y repite** antes de decir que terminaste. Diferencias aceptadas: hora y barra de estado del sistema, datos reales, ancho del teléfono y mosaicos del mapa.

## 4. Pasos

Un paso por vez. Al terminar cada uno: `analyze`, `test`, comprobación visual, `git diff --stat`, y te detienes hasta que el usuario confirme. No hagas commit antes de su confirmación.

### Paso 0. Preparación
1. En `pubspec.yaml`, dentro de `flutter: fonts:`, agrega sin borrar Figtree:

```yaml
    - family: PuntoIcons
      fonts:
        - asset: assets/fonts/PuntoIcons.ttf
```

2. Confirma que `AppColors` y `AppTheme` existen en `lib/core/theme/` con los nombres de `REDISENO_UI.md`, sección 5. Si falta un color, agrégalo.
3. Ejecuta la comprobación visual A. Si un componente no coincide, avisa antes de seguir.
4. Borra el `campus_plan_painter.dart` anterior y los widgets de la fase 1 que queden sin uso.

### Paso 1. Inicio y navegación principal (`01`, `11`)

**Inicio**, cuando no hay mensajes:

```
Column
├── Expanded → SingleChildScrollView → Column
│   ├── HomeHero(campus: <selector actual con CampusLabel(onDark: true)>, account: AccountButton(onDark: true))
│   └── HomeSuggestions(onSelected: sendMessage)
├── ChatInput
└── MainBottomNav (la pone MainShell)
```

- `HomeHero` llega hasta arriba, detrás de la barra de estado. La pantalla no lleva `AppBar` ni `SafeArea` superior.
- **Selector de campus:** conserva el que existe y su lógica. Cambia solo su aspecto usando `CampusLabel` como `child`; quita la línea inferior y la flecha propias. El punto verde sale del encabezado: la misma información va dentro del menú, como "Detectado por tu ubicación" en el campus que corresponda.
- **Avatar:** con sesión abre `AccountSheet`; sin sesión, `initial: null` y `onPressed` inicia sesión como hoy; mientras carga, `loading: true`.
- `AccountSheet` se abre con `showModalBottomSheet(showDragHandle: false, isScrollControlled: true)`. Cierra el panel antes de ejecutar la acción.

**Navegación principal** en `lib/features/shell/presentation/main_shell.dart`:

- Cuatro pestañas: Asistente, Favoritos, Historial y Solicitudes. `home:` de `main.dart` pasa a `MainShell`.
- `IndexedStack` para no perder la conversación. Cada pestaña se construye la primera vez que se visita.
- Oculta la barra cuando el teclado esté abierto (`MediaQuery.viewInsetsOf(context).bottom > 0`). Lee ese valor por encima del `Scaffold`, porque dentro de su `body` puede llegar en cero.
- Atrás de Android: desde otra pestaña vuelve a Asistente; desde Asistente sale de la app. Usa `PopScope`.

**Favoritos e Historial como pestañas.** Es el punto delicado. Antes de editar, lee cómo se abren hoy desde el chat y qué devuelven, y cuéntaselo al usuario en dos líneas. Luego:

- Agrega a cada pantalla un parámetro opcional, por ejemplo `onSelected`. Si es null, funciona como hoy. Si llega, llama a esa función **en lugar de** `Navigator.pop(valor)`.
- `MainShell` recibe el valor, cambia a Asistente y ejecuta la misma acción que hoy ejecuta el chat al volver.
- Si hoy se recargan al abrirse, recárgalas también al volver a tocar su pestaña.
- Dentro de una pestaña no se muestra la flecha de volver.

**Solicitudes como pestaña:**

- Sin sesión: `EmptyState` con título "Inicia sesión para ver tus solicitudes", mensaje "Aquí verás el avance y las respuestas de cada solicitud." y botón "Iniciar sesión con Google".
- Al cerrar sesión no debe quedar ninguna solicitud en pantalla ni en memoria visible. Al iniciar sesión se carga la lista.
- "Mis solicitudes" del panel de cuenta cambia a esta pestaña.

**Pruebas del usuario:** abrir la app, tocar las tres sugerencias, cambiar de campus, recorrer las cuatro pestañas con una conversación abierta, repetir una búsqueda desde Historial, botón atrás, abrir el teclado, iniciar y cerrar sesión.

### Paso 2. Conversación (`02`, `04`, `05`)

- Encabezado: `ChatHeader`, sin `AppBar`. Reemplaza al `HomeHero` desde el primer mensaje. Los íconos de la barra de estado pasan a oscuros.
- Lista: margen de 16 a los lados y arriba, y 12 entre elementos.
- Texto: `MessageBubble`. Lugar: `PlaceCard`. Opciones: `ChatOptions` con `sendMessage(opcion, fromOption: true)`, solo si `isLatest`.
- `PlaceCard.favorite` recibe el botón de favorito actual, con `PuntoIcons.heart` y `PuntoIcons.heartFill` a 24, en `AppColors.navy`. Conserva su lógica.
- Paso `awaiting_photo` en el último mensaje: `DniRequestCard`. "Cancelar" envía la misma opción que hoy. No dibujes además el botón "Cancelar" en `ChatOptions`.
- `login_required`: `PuntoButton(label: 'Iniciar sesión con Google', icon: PuntoIcons.user)` con la acción actual.
- Código `INC-...`: `PuntoButton(secondary: true, icon: PuntoIcons.copy)` con el código como texto y la acción de copiar actual.
- Envío fallido: "No se pudo enviar" en `AppColors.danger` y "Reintentar" con la acción actual.
- Esperando respuesta: `MessageBubble` del asistente con tres puntos de 8 en `AppColors.muted` como `child`.
- `ChatInput` usa el controlador y el foco que ya existen.

**Pruebas del usuario:** buscar un lugar, guardar un favorito, guía y respuesta con botón, solicitud completa con una **imagen de prueba, nunca un DNI real**, cancelar, y enviar sin internet y reintentar.

### Paso 3. Solicitudes (`06`, `07`)

- Lista: `ScreenHeader(title: 'Mis solicitudes')` y `RequestCard`. Margen lateral 16, arriba 4, separación 12.
- Fecha de la tarjeta: `29 dic, 12:26`, en hora local. Si es de otro año, `29 dic 2025`. Créala como función privada de la pantalla, sin tocar `core/utils`.
- Detalle: `ScreenHeader(title: código, onBack: ..., action: copiar)`, `RequestSummary`, "Seguimiento" y `TimelineEvent`. Separación de 28 entre los dos bloques.
- Filas de `RequestSummary`, en este orden y solo si tienen dato: Área, Registrada, Resuelta, Cerrada, Tu mensaje. Si Resuelta y Cerrada tienen la misma fecha, muestra solo Cerrada.
- Íconos del seguimiento según `actor`: `you` → `user`, `assistant` → `chat`, `staff` → `support`, `system` → `clock`.
- `TimelineEvent.body` recibe el `body` tal como llega. Si es null, no se dibuja recuadro.
- Conserva deslizar para actualizar, cargar más, reintentar y sesión vencida.
- Lista vacía: `EmptyState` con "Aún no tienes solicitudes", "Cuando pidas ayuda con un trámite, podrás seguirlo desde aquí." y botón "Ir al asistente".

**Pruebas del usuario:** lista, actualizar, cargar más, detalle con nota y sin nota, copiar código.

### Paso 4. Recorrido, favoritos e historial (`03`, `08`, `09`, `10`)

**Recorrido**
- Sin `AppBar`. El mapa ocupa toda la pantalla, también detrás de la barra de estado.
- `MapButton` de volver: izquierda 16, arriba la barra de estado más 8. Brújula: misma altura, a la derecha 16. Conserva su giro con `angle`.
- Centrar ubicación: derecha 16, siempre 16 por encima del panel y sin quedar tapado por él.
- Ruta: `AppColors.blue`, ancho 7, borde blanco de 2,5. Destino: `DestinationPin` en un marcador de 46×58 con la punta sobre la coordenada. Quita la etiqueta blanca con el nombre, que tapa la ruta.
- Panel: fondo blanco, radio superior 28, relleno 20, `SheetHandle`, `RouteSummary` y `RouteStep`. Conserva el arrastre actual y, dentro del panel, las fotos y la calificación.
- El primer paso lleva `active: true` y el último `isArrival: true`. Usa `PuntoIcons.walk` si el modelo no trae el tipo de giro. No analices el texto para adivinarlo.
- Muestra el texto de cada paso como llega del backend.
- Mantén visible "© OpenStreetMap", por encima del panel.

**Favoritos:** `ScreenHeader(title: 'Favoritos')` y `FavoriteCard`. `detail` muestra bloque y piso si existen; si no, el campus. `onStart: null` si hoy no se puede iniciar el recorrido desde ahí. Vacío: el `EmptyState` del ejemplo `10`; su botón lleva a Asistente y enfoca el campo.

**Historial:** `ScreenHeader(title: 'Historial', action: borrar)` y `HistoryGroup`. Agrupa en Hoy, Ayer y Anteriores solo si el modelo trae la fecha; si no, un solo grupo sin título. Conserva la confirmación al borrar.

**Pruebas del usuario:** recorrido completo, brújula, centrar, arrastrar el panel, ver fotos, quitar un favorito, repetir una búsqueda y borrar el historial.

### Paso 5. Tablet (`12` a `15`)

- Desde 600 de ancho: `MainRail` en lugar de la barra inferior, `HomeHero(account: null)` y chat centrado con 680 como máximo, tanto los mensajes como el campo.
- Desde 840: solicitudes en dos columnas (lista de 400 con `selected` y detalle al lado) y recorrido con panel fijo de 400 a la izquierda.
- Con `MainRail`, el encabezado del chat no repite marca ni avatar: "Asistente" en 24/30 y el selector debajo.
- El celular debe seguir igual que en los pasos anteriores.

### Paso 6. Nombre e ícono
Igual que la fase 6 de `REDISENO_UI.md`.
