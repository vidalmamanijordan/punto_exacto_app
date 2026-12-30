# Rediseño visual de Punto Exacto

Instrucciones para Claude Code. Lee primero `docs/ARQUITECTURA_FLUTTER.md`; si algo de aquí contradice esa arquitectura, gana la arquitectura: dilo antes de cambiar nada.

Las imágenes de `docs/mockups/` son la referencia visual. **Ábrelas antes de programar cada pantalla.** Los textos de los mensajes, lugares y solicitudes que aparecen en ellas son ejemplos: en la app vienen del backend.

## 1. Regla principal

Este trabajo cambia **solo la presentación**. La app ya funciona y fue probada en un teléfono real. Ante la duda entre verse igual al mockup y conservar el comportamiento, conserva el comportamiento y avisa.

### Puedes modificar
- `lib/main.dart`: solo tema, título y pantalla de inicio (esta última, solo en la fase 5).
- `lib/features/*/presentation/screens/` y `lib/features/*/presentation/widgets/`.
- `pubspec.yaml`: solo para declarar fuentes, y `flutter_launcher_icons` en `dev_dependencies`.
- `android/app/src/main/AndroidManifest.xml`: solo `android:label`.
- Archivos de recursos que genere `flutter_launcher_icons`.

### Puedes crear
- `lib/core/theme/` y `lib/core/widgets/`.
- `lib/features/shell/presentation/` (fase 5).

### No modifiques
- `data/`, `domain/` y `presentation/providers/` de cualquier feature: modelos, datasources, repositorios, notifiers y estados.
- `lib/core/config/`, `lib/core/auth/`, `lib/core/utils/` y el `ApiClient`.
- Archivos generados (`*.g.dart`, `*.freezed.dart`).
- El `applicationId`, la firma, los permisos o la configuración de Google. Cambiarlos rompe el inicio de sesión.
- Dependencias que ya existen: no subas versiones.

Si una pantalla necesita un dato que el estado no tiene, **no lo agregues**: omite ese elemento y anótalo en el resumen.

## 2. Comportamientos que deben seguir igual

**Chat**
- Las opciones se envían con `sendMessage(option, fromOption: true)` y solo aparecen en el último mensaje (`isLatest`).
- Se muestran las opciones que manda el backend, con su texto exacto. No las escribas en el código.
- "No se pudo enviar" conserva el botón "Reintentar" y llama a `retryMessage(clientMessageId)`.
- "Iniciar sesión con Google" inicia sesión y luego llama a `resendLastUserMessage()`.
- "Adjuntar foto de DNI" usa `pickDniPhoto` y `sendDniPhoto`.
- El código `INC-...` se puede copiar.
- Los errores de autenticación siguen apareciendo en un SnackBar.
- El selector de campus y la detección por GPS funcionan igual.

**Solicitudes**
- Se conservan: actualizar al deslizar, cargar más, reintentar, aviso de sesión vencida, copiar código y nota de cierre.
- Si un evento no tiene `body`, no se dibuja ningún recuadro vacío.

**Navegación, favoritos e historial**
- Se conservan: ruta, brújula, centrar ubicación, fotos, calificación, y agregar y quitar favoritos.
- Tocar un elemento del historial hace lo mismo que hoy.
- Borrar historial conserva la confirmación que tenga hoy.

## 3. Sistema visual

Idea central: **el dorado marca el destino**. Se usa en el punto del mapa, en el ícono de un lugar y en la marca. No se usa en botones. La única otra excepción es el estado "En atención".

| Token | Valor | Uso |
|---|---|---|
| `navy` | `#0B2A5B` | Acción principal, títulos, burbuja del usuario |
| `blue` | `#1F5FD6` | Ruta, ubicación actual, íconos de sugerencias |
| `gold` | `#F6A800` | Punto de destino |
| `goldSoft` / `onGoldSoft` | `#FFF1D1` / `#8A5A00` | Fondo e ícono de un lugar |
| `blueSoft` | `#DFE9FB` | Pestaña activa, avatar, íconos del seguimiento |
| `noteBg` | `#EAF1FD` | Respuestas del personal y nota de cierre |
| `background` | `#F2F5FA` | Fondo |
| `surface` | `#FFFFFF` | Tarjetas, campos y barras |
| `ink` | `#101F3A` | Texto principal |
| `muted` | `#55637D` | Texto secundario |
| `line` | `#DCE3EE` | Bordes |
| `lineStrong` | `#C6D0E0` | Borde del campo de texto y botones secundarios |
| `danger` | `#A32020` | Cerrar sesión y errores |

**Estados de una solicitud** (fondo / texto). La etiqueta visible sigue siendo `status_label`.

| Estado | Fondo | Texto |
|---|---|---|
| `open` | `#DFE9FB` | `#174AA8` |
| `in_progress` | `#FFF1D1` | `#7A4F00` |
| `awaiting_user` | `#FBE3D6` | `#8A3A12` |
| `resolved` | `#DDF3E6` | `#14683A` |
| `closed` y `unconfirmed` | `#E6EAF1` | `#46536B` |

**Tipografía:** Figtree, incluida en `assets/fonts/`, sin descarga en tiempo de ejecución.

| Uso | Tamaño / alto de línea | Peso |
|---|---|---|
| Título del inicio | 32/36 (tablet 52/56) | 700 |
| Título de sección principal | 28/34 | 700 |
| Título de pantalla secundaria | 20/26 | 700 |
| Título de tarjeta | 17–18/23 | 600–700 |
| Texto y mensajes | 16/23 | 400 |
| Secundario | 14/20 | 400 |
| Etiqueta de estado y pestañas | 13/18 | 600 |

**Espacio y forma**
- Margen lateral: 16 en celular; 24 a 48 en tablet. Separación entre tarjetas: 12.
- Radios: tarjeta principal 24, tarjeta de lista 20, botón 16, dato pequeño 12, panel inferior 28.
- Botones: 52 de alto. Zona táctil mínima: 48×48.
- Borde de 1 px en todas las tarjetas. Sombra solo en la tarjeta de lugar, el bloque del DNI, los botones sobre el mapa y los paneles inferiores.
- Íconos: `Icons.*_outlined` o `*_rounded` de Material, a 22–24.

**Accesibilidad**
- `tooltip` en todo botón que solo tenga ícono.
- La pantalla no debe desbordarse con el texto del sistema al 130 %. No fijes el alto de elementos que contienen texto variable.
- Respeta `MediaQuery.disableAnimationsOf(context)`.

## 4. Diseño responsivo

Decide por el **ancho disponible** (`LayoutBuilder` o `MediaQuery.sizeOf`), nunca por el tipo de dispositivo.

| Ancho | Navegación | Chat | Solicitudes | Recorrido |
|---|---|---|---|---|
| `< 600` | Barra inferior | Ancho completo | Lista y luego detalle | Mapa y panel inferior |
| `600–839` | Riel lateral | Columna de 680 como máximo | Lista (640 máx.) y luego detalle | Mapa y panel inferior de 560 máx. |
| `>= 840` | Riel lateral | Columna de 680 | Lista de 400 y detalle al lado | Panel de 400 a la izquierda y mapa |

Un teléfono en horizontal tiene poca altura: el inicio y las listas deben poder desplazarse.

## 5. Código base

Adapta los nombres a las convenciones del proyecto. Este código no se ha compilado en este proyecto: si tu versión de Flutter pide otra API, ajústalo y explica el cambio.

### `lib/core/theme/app_colors.dart`

```dart
import 'package:flutter/material.dart';

abstract final class AppColors {
  static const navy = Color(0xFF0B2A5B);
  static const blue = Color(0xFF1F5FD6);
  static const gold = Color(0xFFF6A800);
  static const goldSoft = Color(0xFFFFF1D1);
  static const onGoldSoft = Color(0xFF8A5A00);
  static const blueSoft = Color(0xFFDFE9FB);
  static const noteBg = Color(0xFFEAF1FD);
  static const background = Color(0xFFF2F5FA);
  static const surface = Color(0xFFFFFFFF);
  static const ink = Color(0xFF101F3A);
  static const muted = Color(0xFF55637D);
  static const line = Color(0xFFDCE3EE);
  static const lineStrong = Color(0xFFC6D0E0);
  static const danger = Color(0xFFA32020);

  // Plano ilustrado del inicio
  static const planRoad = Color(0xFF1B4180);
  static const planBlock = Color(0xFF15376E);
}
```

### `lib/core/theme/breakpoints.dart`

```dart
abstract final class Breakpoints {
  static const medium = 600.0;
  static const expanded = 840.0;
  static const chatMaxWidth = 680.0;
  static const listMaxWidth = 640.0;
  static const sidePanelWidth = 400.0;
}
```

### `lib/core/theme/app_theme.dart`

```dart
import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppTheme {
  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(seedColor: AppColors.navy).copyWith(
      primary: AppColors.navy,
      onPrimary: Colors.white,
      secondaryContainer: AppColors.blueSoft,
      onSecondaryContainer: AppColors.navy,
      surface: AppColors.surface,
      onSurface: AppColors.ink,
      onSurfaceVariant: AppColors.muted,
      outline: AppColors.lineStrong,
      outlineVariant: AppColors.line,
      error: AppColors.danger,
    );

    const buttonText = TextStyle(
      fontFamily: 'Figtree',
      fontSize: 16,
      fontWeight: FontWeight.w600,
    );
    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      fontFamily: 'Figtree',
      scaffoldBackgroundColor: AppColors.background,
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
            fontSize: 32, height: 36 / 32, fontWeight: FontWeight.w700, letterSpacing: -0.5),
        headlineMedium: TextStyle(
            fontSize: 28, height: 34 / 28, fontWeight: FontWeight.w700, letterSpacing: -0.3),
        titleLarge: TextStyle(fontSize: 20, height: 26 / 20, fontWeight: FontWeight.w700),
        titleMedium: TextStyle(
            fontSize: 17, height: 23 / 17, fontWeight: FontWeight.w600, letterSpacing: 0),
        bodyLarge: TextStyle(fontSize: 16, height: 23 / 16, letterSpacing: 0),
        bodyMedium: TextStyle(fontSize: 14, height: 20 / 14, letterSpacing: 0),
        labelMedium: TextStyle(
            fontSize: 13, height: 18 / 13, fontWeight: FontWeight.w600, letterSpacing: 0),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.navy,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: AppColors.line),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(64, 52),
          shape: buttonShape,
          textStyle: buttonText,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(64, 52),
          backgroundColor: AppColors.surface,
          foregroundColor: AppColors.navy,
          side: const BorderSide(color: AppColors.lineStrong),
          shape: buttonShape,
          textStyle: buttonText,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.blueSoft,
        elevation: 0,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontFamily: 'Figtree',
            fontSize: 13,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? AppColors.navy : AppColors.muted,
          );
        }),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.surface,
        showDragHandle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.ink,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
```

Revisa que `showDragHandle: true` no duplique la barra que ya dibuja algún panel existente. Si se duplica, quita la barra dibujada a mano.

### `lib/core/widgets/campus_plan_painter.dart`

El plano del inicio. Es decorativo: envuélvelo en `ExcludeSemantics`.

```dart
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Plano ilustrado con una ruta que termina en el punto dorado.
/// Dibujado sobre una base de 390 x 372 y alineado abajo a la derecha.
class CampusPlanPainter extends CustomPainter {
  const CampusPlanPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.clipRect(Offset.zero & size);
    final widthScale = size.width / 390;
    final heightScale = size.height / 372;
    final scale = widthScale < heightScale ? widthScale : heightScale;
    canvas.translate(size.width - 390 * scale, size.height - 372 * scale);
    canvas.scale(scale);

    Paint stroke(Color color, double width) => Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final roads = Path()
      ..moveTo(-1200, 252)
      ..lineTo(150, 252)
      ..quadraticBezierTo(170, 252, 170, 272)
      ..lineTo(170, 400)
      ..moveTo(150, 252)
      ..lineTo(300, 252)
      ..quadraticBezierTo(322, 252, 322, 230)
      ..lineTo(322, 196)
      ..quadraticBezierTo(322, 176, 342, 176)
      ..lineTo(420, 176)
      ..moveTo(322, 230)
      ..lineTo(322, 400)
      ..moveTo(170, 336)
      ..lineTo(322, 336);
    canvas.drawPath(roads, stroke(AppColors.planRoad, 16));

    final block = Paint()..color = AppColors.planBlock;
    for (final rect in const [
      Rect.fromLTWH(18, 270, 126, 54),
      Rect.fromLTWH(18, 338, 60, 60),
      Rect.fromLTWH(192, 274, 108, 42),
      Rect.fromLTWH(192, 354, 108, 40),
      Rect.fromLTWH(344, 200, 70, 80),
      Rect.fromLTWH(344, 298, 70, 90),
    ]) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(8)),
        block,
      );
    }

    final route = Path()
      ..moveTo(44, 252)
      ..lineTo(300, 252)
      ..quadraticBezierTo(322, 252, 322, 230)
      ..lineTo(322, 206);
    canvas.drawPath(route, stroke(Colors.white, 5));

    const start = Offset(44, 252);
    canvas.drawCircle(start, 9, Paint()..color = AppColors.navy);
    canvas.drawCircle(start, 9, stroke(Colors.white, 5));

    const destination = Offset(322, 196);
    canvas.drawCircle(
      destination,
      30,
      Paint()..color = AppColors.gold.withAlpha(46),
    );
    canvas.drawCircle(destination, 13, Paint()..color = AppColors.gold);
    canvas.drawCircle(destination, 13, stroke(Colors.white, 4));
  }

  @override
  bool shouldRepaint(covariant CampusPlanPainter oldDelegate) => false;
}
```

### `pubspec.yaml`

Agrega dentro de la sección `flutter:` que ya existe, sin duplicarla:

```yaml
  fonts:
    - family: Figtree
      fonts:
        - asset: assets/fonts/Figtree-Regular.ttf
          weight: 400
        - asset: assets/fonts/Figtree-Medium.ttf
          weight: 500
        - asset: assets/fonts/Figtree-SemiBold.ttf
          weight: 600
        - asset: assets/fonts/Figtree-Bold.ttf
          weight: 700
```

## 6. Fases

Aplica **una fase por vez**. Al terminar:

1. Ejecuta `.\.fvm\flutter_sdk\bin\flutter.bat analyze` y `.\.fvm\flutter_sdk\bin\flutter.bat test`. Antes del rediseño hay 3 avisos informativos y 7 pruebas correctas: no debe haber avisos nuevos ni pruebas rotas. Si un texto visible cambió a propósito, ajusta solo el texto que busca la prueba; no borres pruebas.
2. Muestra la salida de `git diff --stat` y confirma que no tocaste archivos prohibidos.
3. Entrega la lista corta de pruebas de la fase para el teléfono.
4. **Detente y espera** a que el usuario confirme que funciona. No des la fase por aprobada ni hagas commit antes.

### Fase 1. Tema, marca, barra superior e inicio
Mockups: `01`, `11`.

- Crear el tema y aplicarlo en `main.dart`. Título de la app: `Punto Exacto`.
- Declarar las fuentes.
- Encabezado del chat: marca, "Punto Exacto" completo y debajo el selector "Campus Juliaca". El nombre nunca debe salir como "Pun...". Hasta la fase 5, favoritos e historial siguen a la derecha como íconos, junto al avatar. En pantallas angostas, oculta la marca antes que cortar el nombre.
- El indicador verde de campus detectado por GPS se conserva dentro del selector.
- Avatar: abre un panel inferior con nombre, correo, "Mis solicitudes" y "Cerrar sesión", con las mismas acciones del menú actual. Sin sesión, el botón inicia sesión como hoy.
- Inicio (chat sin mensajes): bloque azul con el plano, título "¿A dónde quieres llegar?" y tres sugerencias que llaman a `sendMessage(texto)`: "Residencia de señoritas", "¿Cómo ingreso a B-Learning?" y "Olvidé mi contraseña de B-Learning".
- El inicio desaparece al enviar el primer mensaje. Con el teclado abierto no debe desbordarse.
- Barra de estado con íconos claros sobre el bloque azul y oscuros en el resto.

**Probar:** abrir la app, tocar cada sugerencia, cambiar de campus, iniciar y cerrar sesión.

### Fase 2. Conversación
Mockups: `02`, `04`, `05`.

- Burbuja del usuario azul marino; la del asistente, blanca con borde. Ancho máximo: 80 % en celular y 520 en tablet.
- Tarjeta de lugar: ícono dorado suave, nombre, corazón, datos de bloque, piso y sala en tres recuadros, y botón principal "Iniciar recorrido". Si falta un dato, no se muestra su recuadro.
- Opciones del asistente: botones secundarios. Dos opciones cortas van en una fila; si no caben, una debajo de otra.
- Paso del DNI: tarjeta con "Solo la verá el personal que atiende tu solicitud.", botón principal para adjuntar y "Cancelar" secundario.
- Campo de texto de 56 de alto con el botón de enviar dentro. Texto de ayuda: "Escribe un lugar o una consulta".
- Mientras espera respuesta: tres puntos dentro de una burbuja del asistente, sin animación si el sistema la desactiva.
- Mensaje fallido: texto en `danger` y "Reintentar" con zona táctil de 48.

**Probar:** buscar un lugar, recibir una guía y responder con un botón, solicitud completa con una **imagen de prueba** en lugar del DNI, cancelar, y enviar sin internet y reintentar.

### Fase 3. Mis solicitudes
Mockups: `06`, `07`.

- Lista: estado y fecha arriba, asunto debajo y código al final.
- Detalle: tarjeta con estado, asunto y datos; luego "Seguimiento" con la línea que une los eventos.
- Respuestas del personal y nota de cierre en un recuadro `noteBg`.
- Lista vacía: "Aún no tienes solicitudes" y un botón que lleva al asistente.
- Error: explica qué pasó y ofrece "Reintentar".

**Probar:** abrir la lista, deslizar para actualizar, cargar más, abrir una solicitud con nota y otra sin nota, y copiar el código.

### Fase 4. Recorrido, favoritos e historial
Mockups: `03`, `08`, `09`, `10`.

- Mapa a pantalla completa; volver, brújula y centrar son botones blancos circulares de 52. Conserva la atribución de OpenStreetMap visible.
- Ruta `blue` de 7 con borde blanco. Destino: marcador azul marino con punto dorado. No cambies el proveedor de mapas ni la lógica de rutas.
- Panel: foto, nombre, distancia y tiempo, y los pasos. Muestra "menos de 1 min a pie" cuando el tiempo sea 0, y "37 m" con espacio. Son cambios de texto en el widget, no en el cálculo.
- Cada paso muestra la instrucción tal como llega del backend. El mockup la abrevia, pero no la recortes en el código. El ícono depende del texto solo si el modelo ya trae el tipo de giro; si no, usa el de caminar.
- El último paso, el de llegada, usa el ícono de lugar en dorado suave.
- Favoritos: tarjetas con corazón relleno e "Iniciar recorrido", si esa acción ya existe ahí. Sin favoritos: ilustración, texto y "Buscar un lugar".
- Historial: agrupado en "Hoy", "Ayer" y "Anteriores" **solo si el modelo ya trae la fecha**; si no, una sola lista. Título: "Historial".

**Probar:** recorrido completo, brújula, centrar, foto, agregar y quitar un favorito, repetir una búsqueda y borrar el historial.

### Fase 5. Navegación principal y tablet
Mockups: `12` a `15`.

Es la fase con más riesgo: cambia cómo se llega a las pantallas. No la empieces sin haber hecho commit de la fase 4.

- Crear `MainShell` con cuatro destinos: Asistente, Favoritos, Historial y Solicitudes. `NavigationBar` por debajo de 600 y `NavigationRail` desde 600.
- Mantener la conversación al cambiar de pestaña. Usa `IndexedStack`, pero crea cada pestaña la primera vez que se visita, para no pedir datos de más al abrir la app.
- **Antes de mover Favoritos e Historial**, revisa cómo devuelven su resultado al chat (`Navigator.pop(valor)`, provider u otro). Al convertirse en pestañas ya no pueden hacer `pop`: recibe una función y cambia a la pestaña Asistente. Explica qué encontraste antes de modificarlo.
- Favoritos e Historial deben refrescarse al volver a su pestaña si hoy se refrescan al abrirse.
- Solicitudes sin sesión: explica que se necesita iniciar sesión y muestra "Iniciar sesión con Google". Tras cerrar sesión no deben quedar solicitudes en pantalla.
- Quitar favoritos e historial del encabezado del chat y "Mis solicitudes" se mantiene en el panel de cuenta.
- El botón atrás de Android, desde otra pestaña, vuelve a Asistente; desde Asistente, sale.
- Ocultar la barra inferior con el teclado abierto.
- El recorrido se abre por encima de la navegación principal.
- Aplicar la tabla de la sección 4.

**Probar:** cambiar de pestaña con una conversación abierta, repetir una búsqueda desde Historial, abrir Solicitudes con y sin sesión, botón atrás, y girar una tablet o un emulador.

### Fase 6. Nombre e ícono
- `android:label="Punto Exacto"`.
- `flutter_launcher_icons` en `dev_dependencies` con `assets/icon/icon.png`, y para el ícono adaptable `assets/icon/icon_foreground.png` sobre `#0B2A5B`.
- No cambies el `applicationId`.
- Desinstala y vuelve a instalar para ver el ícono nuevo. Eso borra los datos locales: el historial y los favoritos podrían perderse si dependen del dispositivo.

**Probar:** ícono y nombre en el teléfono, y el inicio de sesión con Google.

## 7. Primer mensaje para Claude Code

```
Lee docs/ARQUITECTURA_FLUTTER.md y docs/REDISENO_UI.md completos y mira las
imágenes de docs/mockups. Aplica SOLO la fase 1. Antes de editar, dime qué
archivos vas a tocar. Al terminar ejecuta analyze y test, muéstrame
git diff --stat y detente para que yo la pruebe en mi teléfono.
```

Cuando el usuario confirme la fase, continúa con: `La fase 1 funciona. Haz commit y aplica SOLO la fase 2.`
