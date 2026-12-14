# Arquitectura Flutter — Punto Exacto App

> Proyecto: `punto_exacto_app`  
> Fecha de auditoría: 2026-12-10  
> Auditor: revisión de arquitectura (solo lectura)

---

## 1. Versiones y dependencias

### Entorno

| Componente | Versión |
|---|---|
| Dart SDK | `^3.13.2` |
| Flutter | No fijado en pubspec (sigue el SDK Dart) |
| App version | `1.0.0+1` |

### Dependencias de producción

| Paquete | Versión | Propósito |
|---|---|---|
| `flutter_riverpod` | `^3.4.3` | Manejo de estado reactivo (Provider, Notifier, FutureProvider) |
| `dio` | `^5.7.0` | Cliente HTTP; único punto de salida a la API de Laravel |
| `freezed_annotation` | `^3.1.0` | Modelos inmutables con `copyWith`, `==`, `hashCode` generados |
| `json_annotation` | `^4.12.0` | Serialización/deserialización JSON (companion de freezed) |
| `shared_preferences` | `^2.3.3` | Persistencia liviana: `device_id` generado en primer arranque |
| `geolocator` | `^13.0.2` | GPS: posición actual y stream de posición en vivo |
| `flutter_map` | `^7.0.2` | Mapa vectorial con tiles OpenStreetMap (sin clave de API) |
| `latlong2` | `^0.9.1` | Tipo `LatLng` usado por `flutter_map` |
| `flutter_compass` | `^0.8.0` | Stream de heading magnético del dispositivo (brújula) |
| `uuid` | `^4.5.1` | Genera el UUID v4 del `device_id` |
| `cupertino_icons` | `^1.0.8` | Iconos estilo iOS |

### Dependencias de desarrollo

| Paquete | Propósito |
|---|---|
| `build_runner` | Ejecuta los generadores de código |
| `freezed` | Generador para modelos `@freezed` |
| `json_serializable` | Genera `fromJson`/`toJson` |
| `flutter_lints` | Reglas de lint recomendadas para Flutter |
| `flutter_test` | Framework de pruebas |

---

## 2. Árbol de `lib/`

```
lib/
├── main.dart                        # Punto de entrada; envuelve en ProviderScope, carga ChatScreen
│
├── core/                            # Código transversal, sin dependencia de ningún feature
│   ├── config/
│   │   └── app_config.dart          # URL base de la API, timeouts, umbral de llegada (15 m)
│   ├── device/
│   │   ├── device_id_service.dart   # Genera/persiste UUID en SharedPreferences
│   │   └── device_id_provider.dart  # Riverpod: Provider<DeviceIdService> + FutureProvider<String>
│   ├── location/
│   │   └── location_service.dart    # Pide permiso GPS y obtiene posición; devuelve sealed LocationResult
│   ├── network/
│   │   ├── api_client.dart          # Instancia única de Dio; LogInterceptor solo en debug; manejo de errores
│   │   └── api_exception.dart       # Excepción tipada con message + statusCode
│   └── utils/
│       ├── geo_utils.dart           # distanceInMeters() — fórmula Haversine (igual que el backend)
│       └── lat_lng_tween.dart       # LatLngTween: anima el marcador GPS entre dos posiciones
│
└── features/                        # Un directorio por funcionalidad (feature-first)
    ├── ai_chat/                     # Chat con el asistente
    │   ├── data/
    │   │   ├── datasources/
    │   │   │   └── ai_chat_remote_datasource.dart
    │   │   ├── models/
    │   │   │   ├── campus_model.dart
    │   │   │   ├── chat_message.dart
    │   │   │   ├── chat_response.dart  (+ .freezed.dart + .g.dart)
    │   │   │   ├── faq_model.dart      (+ .freezed.dart + .g.dart)
    │   │   │   ├── knowledge_base_model.dart (+ .freezed.dart + .g.dart)
    │   │   │   └── place_model.dart    (+ .freezed.dart + .g.dart)
    │   │   └── repositories/
    │   │       └── ai_chat_repository_impl.dart
    │   ├── domain/
    │   │   └── repositories/
    │   │       └── ai_chat_repository.dart  (contrato abstracto)
    │   └── presentation/
    │       ├── providers/
    │       │   ├── ai_chat_notifier.dart        # Lógica de chat + dispara logSearch
    │       │   ├── ai_chat_state.dart           # Estado del chat (messages, isLoading, etc.)
    │       │   ├── ai_chat_providers.dart       # Wiring DI: apiClient → dataSource → repository
    │       │   ├── campus_providers.dart        # FutureProvider<List<CampusModel>> GET /campuses
    │       │   └── campus_detection_provider.dart # FutureProvider: GPS → campus más cercano
    │       ├── screens/
    │       │   └── chat_screen.dart             # Pantalla principal de la app
    │       └── widgets/
    │           ├── chat_bubble.dart             # Burbuja de mensaje (user/assistant + tarjetas)
    │           └── place_result_card.dart       # Tarjeta de lugar con toggle favorito + botón navegar
    │
    ├── directions/                  # Navegación a pie
    │   ├── data/
    │   │   ├── datasources/
    │   │   │   └── directions_remote_datasource.dart
    │   │   ├── models/
    │   │   │   ├── directions_response.dart   (+ .freezed.dart + .g.dart)
    │   │   │   ├── navigation_step_model.dart (+ .freezed.dart + .g.dart)
    │   │   │   └── route_waypoint_model.dart  (+ .freezed.dart + .g.dart)
    │   │   └── repositories/
    │   │       └── directions_repository_impl.dart
    │   ├── domain/
    │   │   └── repositories/
    │   │       └── directions_repository.dart  (contrato abstracto)
    │   └── presentation/
    │       ├── providers/
    │       │   ├── directions_providers.dart   # Wiring DI para directions
    │       │   ├── navigation_notifier.dart    # Flujo de navegación en vivo + detección de llegada
    │       │   └── navigation_state.dart       # Enum NavigationStatus + datos de ruta
    │       ├── screens/
    │       │   └── navigation_screen.dart      # Mapa flutter_map + brújula + panel de pasos
    │       └── widgets/
    │           ├── navigation_steps_panel.dart # DraggableScrollableSheet con resumen + pasos
    │           └── user_location_marker.dart   # Punto azul animado con halo pulsante
    │
    ├── favorites/                   # Lugares favoritos (by device_id)
    │   ├── data/
    │   │   ├── datasources/
    │   │   │   └── favorites_remote_datasource.dart
    │   │   ├── models/
    │   │   │   └── favorite_model.dart  (+ .freezed.dart + .g.dart)
    │   │   └── repositories/
    │   │       └── favorites_repository_impl.dart
    │   ├── domain/
    │   │   └── repositories/
    │   │       └── favorites_repository.dart
    │   └── presentation/
    │       ├── providers/
    │       │   ├── favorites_notifier.dart    # FavoritesState + toggle optimista
    │       │   └── favorites_providers.dart   # Wiring DI para favorites
    │       └── screens/
    │           └── favorites_screen.dart      # Lista de favoritos con pull-to-refresh
    │
    ├── ratings/                     # Valoración de lugares al llegar
    │   ├── data/
    │   │   ├── datasources/
    │   │   │   └── ratings_remote_datasource.dart
    │   │   └── repositories/
    │   │       └── ratings_repository_impl.dart
    │   ├── domain/
    │   │   └── repositories/
    │   │       └── ratings_repository.dart
    │   └── presentation/
    │       ├── providers/
    │       │   └── ratings_providers.dart     # Wiring DI para ratings
    │       └── widgets/
    │           └── rating_dialog.dart         # BottomSheet de estrellas + comentario opcional
    │
    └── search_history/              # Historial de búsquedas del usuario
        ├── data/
        │   ├── datasources/
        │   │   └── search_history_remote_datasource.dart
        │   ├── models/
        │   │   └── search_history_model.dart  (+ .freezed.dart + .g.dart)
        │   └── repositories/
        │       └── search_history_repository_impl.dart
        ├── domain/
        │   └── repositories/
        │       └── search_history_repository.dart
        └── presentation/
            ├── providers/
            │   ├── search_history_notifier.dart   # SearchHistoryState + logSearch silencioso
            │   └── search_history_providers.dart  # Wiring DI para search_history
            └── screens/
                └── search_history_screen.dart     # Lista con opción de repetir búsqueda
```

---

## 3. Arquitectura y convenciones

### Patrón general

La app sigue **Clean Architecture por feature** con tres capas bien separadas:

```
presentation  →  domain  →  data
(providers,       (reposito-   (datasource,
 screens,          ries         models,
 widgets)          abstract)    repository_impl)
```

- **Data**: `RemoteDataSource` hace la llamada HTTP con Dio y parsea el JSON. `RepositoryImpl` implementa el contrato del dominio delegando al datasource.
- **Domain**: Solo el contrato abstracto (`abstract class XRepository`). No hay use-cases separados — la capa de presentación llama al repositorio directamente.
- **Presentation**: `Notifier<State>` maneja el estado y llama al repositorio vía `ref.read(...)`. Los widgets son `ConsumerWidget` o `ConsumerStatefulWidget`.

### Manejo de estado (Riverpod 3.x)

| Tipo de provider | Uso |
|---|---|
| `Provider<T>` | Dependencias singleton (ApiClient, DataSource, Repository) |
| `FutureProvider<T>` | Datos asíncronos de solo lectura (campuses, deviceId, campusDetection) |
| `NotifierProvider<N,S>` | Estado mutable con lógica (chat, navigation, favorites, searchHistory) |

### Cliente HTTP

`ApiClient` (`lib/core/network/api_client.dart`) es la única instancia de Dio en la app. Se registra en `apiClientProvider` y todos los features lo consumen a través de `ref.watch(apiClientProvider)`. Nunca se instancia Dio directamente fuera de este archivo.

### Modelos inmutables

Los modelos que llegan del backend usan `@freezed`. Generan `.freezed.dart` y `.g.dart`. La excepción es `CampusModel` y `ChatMessage`, que son clases manuales simples (no usan freezed).

### Inyección de dependencias

No hay un contenedor DI externo. El grafo se construye manualmente en los archivos `*_providers.dart` de cada feature:

```
apiClientProvider  →  xRemoteDataSourceProvider  →  xRepositoryProvider  →  notifier
```

### Configuración de entorno

`AppConfig` (`lib/core/config/app_config.dart`) es una clase con constantes estáticas. Variables relevantes:

- `apiBaseUrl` — URL base de la API (IP de desarrollo hardcodeada, con una alternativa comentada)
- `connectTimeout` / `receiveTimeout` — 10 segundos cada uno
- `arrivalThresholdMeters` — 15 metros para detectar llegada al destino

**No hay archivo `.env` ni soporte multi-entorno** (dev/staging/prod).

### Servicios de dispositivo

| Servicio | Archivo | Descripción |
|---|---|---|
| GPS | `core/location/location_service.dart` | Pide permiso y obtiene posición; devuelve `sealed LocationResult` |
| Device ID | `core/device/device_id_service.dart` | UUID v4 generado una sola vez, persistido en `SharedPreferences` bajo la clave `device_id` |
| Brújula | Consumida directamente en `navigation_screen.dart` | Stream de `FlutterCompass.events` para rotar el mapa |

---

## 4. Mapa por funcionalidad

### 4.1 ai_chat — Chat con el asistente

| Elemento | Ruta |
|---|---|
| **Endpoint API** | `POST /api/ai/chat` — body: `{ message, campus_id? }` |
| **Datasource** | `features/ai_chat/data/datasources/ai_chat_remote_datasource.dart` — `sendMessage(message, campusId?)` |
| **Repository impl** | `features/ai_chat/data/repositories/ai_chat_repository_impl.dart` — delega al datasource |
| **Repository contract** | `features/ai_chat/domain/repositories/ai_chat_repository.dart` |
| **State** | `features/ai_chat/presentation/providers/ai_chat_state.dart` — `AiChatState(messages, isLoading, errorMessage, selectedCampusId)` |
| **Notifier** | `features/ai_chat/presentation/providers/ai_chat_notifier.dart` — `sendMessage()`, `setCampus()` |
| **DI wiring** | `features/ai_chat/presentation/providers/ai_chat_providers.dart` |
| **Campus list** | `features/ai_chat/presentation/providers/campus_providers.dart` — `GET /api/campuses` |
| **Detección de campus** | `features/ai_chat/presentation/providers/campus_detection_provider.dart` — GPS → campus más cercano por Haversine |
| **Pantalla** | `features/ai_chat/presentation/screens/chat_screen.dart` |
| **Widgets** | `chat_bubble.dart`, `place_result_card.dart` |
| **Modelos** | `ChatMessage`, `ChatResponse`, `ChatResponseData`, `PlaceModel`, `FaqModel`, `KnowledgeBaseModel`, `CampusModel` |

**Respuesta del backend** (`ChatResponseData`):
- `intent` — string con el tipo de intención detectada
- `place?` — `PlaceModel` si se encontró un lugar específico
- `faqs[]` — lista de preguntas frecuentes relacionadas
- `knowledge_base[]` — artículos de base de conocimiento relacionados

**Flujo de un mensaje**:
1. `ChatScreen._handleSend()` → `aiChatNotifierProvider.notifier.sendMessage(text)`
2. `AiChatNotifier.sendMessage()` agrega el mensaje del usuario al estado de inmediato (UI reactiva)
3. Llama a `aiChatRepositoryProvider.sendMessage(message, campusId?)`
4. `AiChatRepositoryImpl` → `AiChatRemoteDataSource` → `POST /api/ai/chat`
5. Respuesta JSON deserializada a `ChatResponse` (freezed + json_serializable)
6. Se agrega `ChatMessage(assistant, text, responseData)` al estado
7. `AiChatNotifier` llama en paralelo a `searchHistoryNotifierProvider.logSearch(text, placeId?)`

---

### 4.2 directions — Navegación a pie

| Elemento | Ruta |
|---|---|
| **Endpoint API** | `POST /api/directions` — body: `{ origin_lat, origin_lng, place_id }` |
| **Datasource** | `features/directions/data/datasources/directions_remote_datasource.dart` — `getDirections(originLat, originLng, placeId)` |
| **Repository impl** | `features/directions/data/repositories/directions_repository_impl.dart` |
| **Repository contract** | `features/directions/domain/repositories/directions_repository.dart` |
| **State** | `features/directions/presentation/providers/navigation_state.dart` — `NavigationState(status, route, currentPosition, errorMessage)` con enum `NavigationStatus {idle, loadingRoute, navigating, arrived, error}` |
| **Notifier** | `features/directions/presentation/providers/navigation_notifier.dart` — `startNavigation(placeId)`, `stopNavigation()` |
| **DI wiring** | `features/directions/presentation/providers/directions_providers.dart` |
| **Pantalla** | `features/directions/presentation/screens/navigation_screen.dart` (474 líneas) |
| **Widgets** | `navigation_steps_panel.dart`, `user_location_marker.dart` |
| **Modelos** | `DirectionsResponse`, `DirectionsData`, `RouteWaypointModel`, `NavigationStepModel` |

**Respuesta del backend** (`DirectionsData`):
- `place` — datos del lugar destino
- `distance_meters` — distancia total calculada por Dijkstra
- `duration_minutes` — tiempo estimado a pie
- `origin_waypoint` — waypoint de origen en el grafo
- `waypoints[]` — lista de `RouteWaypointModel` que forman la ruta
- `steps[]` — instrucciones textuales de navegación; si está vacío, no se dibuja la polilínea

**Lógica de llegada**: `NavigationNotifier._checkArrival()` compara la posición GPS actual con el último waypoint usando `distanceInMeters()`. Umbral: `AppConfig.arrivalThresholdMeters = 15 m`. Al llegar activa el `RatingDialog`.

---

### 4.3 favorites — Lugares favoritos

| Elemento | Ruta |
|---|---|
| **Endpoints API** | `GET /api/favorites?device_id=X`, `POST /api/favorites`, `DELETE /api/favorites/by-place/{id}` |
| **Datasource** | `features/favorites/data/datasources/favorites_remote_datasource.dart` — `getFavorites`, `addFavorite`, `removeFavorite` |
| **Repository impl** | `features/favorites/data/repositories/favorites_repository_impl.dart` |
| **Repository contract** | `features/favorites/domain/repositories/favorites_repository.dart` |
| **State + Notifier** | `features/favorites/presentation/providers/favorites_notifier.dart` — `FavoritesState`, `FavoritesNotifier` con `toggleFavorite()` optimista |
| **DI wiring** | `features/favorites/presentation/providers/favorites_providers.dart` |
| **Pantalla** | `features/favorites/presentation/screens/favorites_screen.dart` |
| **Modelo** | `FavoriteModel(id, device_id?, place, created_at?)` — reutiliza `PlaceModel` del feature `ai_chat` |

**Patrón optimista**: al desmarcar un favorito, se elimina de la lista local antes de confirmar con el backend. Si la llamada HTTP falla, se restaura la lista anterior.

---

### 4.4 ratings — Valoraciones

| Elemento | Ruta |
|---|---|
| **Endpoint API** | `POST /api/ratings` — body: `{ place_id, rating (1-5), comment? }` |
| **Datasource** | `features/ratings/data/datasources/ratings_remote_datasource.dart` — `submitRating(placeId, rating, comment?)` |
| **Repository impl** | `features/ratings/data/repositories/ratings_repository_impl.dart` |
| **Repository contract** | `features/ratings/domain/repositories/ratings_repository.dart` |
| **DI wiring** | `features/ratings/presentation/providers/ratings_providers.dart` |
| **Widget** | `features/ratings/presentation/widgets/rating_dialog.dart` — `showRatingDialog(context, ref, placeId, placeName)` |

**Trigger**: se llama desde `NavigationScreen` cuando `navState.status == NavigationStatus.arrived`, con un delay de 800 ms para que el usuario vea el SnackBar de llegada primero. No hay pantalla dedicada; es un `BottomSheet` modal.

---

### 4.5 search_history — Historial de búsquedas

| Elemento | Ruta |
|---|---|
| **Endpoints API** | `GET /api/search-histories?device_id=X`, `POST /api/search-histories`, `DELETE /api/search-histories/clear` |
| **Datasource** | `features/search_history/data/datasources/search_history_remote_datasource.dart` — `getHistory`, `logSearch` (silencioso), `clearHistory` |
| **Repository impl** | `features/search_history/data/repositories/search_history_repository_impl.dart` |
| **Repository contract** | `features/search_history/domain/repositories/search_history_repository.dart` |
| **State + Notifier** | `features/search_history/presentation/providers/search_history_notifier.dart` — `SearchHistoryState`, `SearchHistoryNotifier` con `loadHistory`, `logSearch`, `clearHistory` |
| **DI wiring** | `features/search_history/presentation/providers/search_history_providers.dart` |
| **Pantalla** | `features/search_history/presentation/screens/search_history_screen.dart` |
| **Modelo** | `SearchHistoryModel(id, search_text, place?, created_at?)` |

**Integración con chat**: `AiChatNotifier.sendMessage()` llama a `searchHistoryNotifierProvider.notifier.logSearch()` después de cada respuesta exitosa. El datasource captura cualquier error de red silenciosamente para no interrumpir el flujo del chat.

**Repetir búsqueda**: `SearchHistoryScreen` hace `Navigator.pop(item.searchText)` al tocar un ítem. `ChatScreen` recibe ese valor como `repeatedSearch` y lo reenvía al notifier del chat.

---

## 5. Navegación entre pantallas

No hay un router declarativo (go_router, auto_route). Se usa `Navigator.of(context).push(MaterialPageRoute(...))` directamente desde los widgets:

```
ChatScreen (home)
 ├──► FavoritesScreen          (AppBar → icon button)
 ├──► SearchHistoryScreen       (AppBar → icon button)
 │       └── pop(String)        (devuelve texto para repetir búsqueda)
 └──► NavigationScreen(placeId, placeName)   (PlaceResultCard → botón "Iniciar recorrido")
         └── showRatingDialog()  (al detectar llegada, como BottomSheet modal)
```

No existe navegación por rutas nombradas ni protección de rutas (guards). Toda la app corre sin autenticación.

---

## 6. Configuración de entorno y URL base

La URL base está hardcodeada en `lib/core/config/app_config.dart`:

- Variable: `apiBaseUrl`
- Valor actual: IP local de red LAN (modo desarrollo)
- Hay una segunda IP comentada (segunda red de desarrollo)

**No existe** mecanismo para cambiar el entorno (dev/staging/prod) sin modificar el código. No se usa `--dart-define`, `flutter_dotenv` ni ningún archivo de configuración por entorno.

---

## 7. Puntos de extensión para módulo de Incidencias

### 7.1 Inicio de sesión con Google

**No existe ninguna infraestructura de autenticación.** Para agregarlo:

- Punto de entrada: `lib/main.dart` o una nueva pantalla de login
- Paquete sugerido: `google_sign_in` + backend Sanctum
- El token JWT que devuelva Sanctum debe agregarse como header `Authorization: Bearer <token>` en `ApiClient._dio.options.headers` o en un interceptor nuevo dentro de `ApiClient`
- El `device_id` anónimo actualmente usado en favoritos e historial deberá migrar o coexistir con el ID de usuario autenticado

### 7.2 Token de autenticación en las peticiones

Punto de intervención: `lib/core/network/api_client.dart`, método constructor. Agregar un `InterceptorsWrapper` que lea el token del almacenamiento (SharedPreferences o flutter_secure_storage) y lo inyecte en el header `Authorization` de cada request. El interceptor ya existe el slot (`_dio.interceptors.add(...)`) —solo se usa para logging en debug—.

### 7.3 Pantalla "Mis solicitudes" (bandeja de incidencias del estudiante)

- Crear `lib/features/incidents/` con la misma estructura que los features existentes
- Registrar el nuevo endpoint en un `incidents_remote_datasource.dart`
- Agregar un botón en el `AppBar` de `ChatScreen` (siguiendo el patrón de favoritos e historial)
- Navegar con `Navigator.push(MaterialPageRoute(builder: (_) => MyIncidentsScreen()))`

### 7.4 Adjuntar imágenes en el chat

- Punto de extensión en `AiChatRemoteDataSource.sendMessage()`: cambiar el body de JSON a `FormData` de Dio cuando haya imagen
- En la UI, `ChatScreen` necesita un botón de adjuntar junto al campo de texto
- El modelo `ChatMessage` debe poder llevar un campo `imageBytes` o `imagePath` opcional

### 7.5 Tarjetas especiales en la conversación

**Punto clave**: `ChatBubble` (`lib/features/ai_chat/presentation/widgets/chat_bubble.dart`, líneas 52-65) ya tiene el patrón:

```dart
if (!_isUser && message.responseData != null) {
  if (message.responseData!.place != null) → PlaceResultCard
  if (message.responseData!.faqs.isNotEmpty) → _FaqList
}
```

Para agregar una tarjeta de incidencia:
1. Agregar campo `IncidentCard? incident` en `ChatResponseData` (freezed)
2. Regenerar con `build_runner`
3. Agregar `if (message.responseData!.incident != null) → IncidentCard(...)` en `ChatBubble`

**Para flujo conversacional de varios pasos** (rol → código → confirmación → foto de DNI):
- El backend debe devolver `intent = 'incident_flow'` y un campo `step` indicando el paso actual
- En `AiChatState`, agregar `IncidentFlowState? incidentFlow` que preserve los datos parciales entre mensajes
- `AiChatNotifier.sendMessage()` debe adjuntar el contexto del flujo a cada petición siguiente

---

## 8. Deuda técnica

### 8.1 Archivos por encima de 300 líneas

| Archivo | Líneas | Problema |
|---|---|---|
| `features/directions/presentation/screens/navigation_screen.dart` | **474** | La pantalla tiene lógica de brújula, gestión de gestos, animación de posición, control del mapa y detección de llegada todo mezclado en un solo `ConsumerStatefulWidget`. Debería extractar al menos la lógica de brújula/gestos a un controlador o mixin separado. |
| `features/ai_chat/presentation/screens/chat_screen.dart` | **247** | Límite aceptable, aunque el widget mezcla UI de campus (dropdown + detección automática) con UI de chat. |
| `features/ratings/presentation/widgets/rating_dialog.dart` | **164** | Aceptable. |

### 8.2 Lógica en widgets

- `NavigationScreen._buildMap()` (líneas 207-412) construye toda la capa de marcadores, polilíneas y botones inline. Demasiado acoplada al widget.
- `NavigationScreen` maneja 3 `Timer`, 1 `StreamSubscription<CompassEvent>`, 1 `ValueNotifier<double>` y 1 `DraggableScrollableController` directamente en el `State`. Ninguno está encapsulado en un objeto controlador propio.

### 8.3 URL de API hardcodeada

`AppConfig.apiBaseUrl` tiene una IP de red LAN fija (`http://192.168.145.8:8000/api`). Fallará en cualquier entorno distinto al de desarrollo del autor. No hay mecanismo de `--dart-define` ni flavors.

### 8.4 Falta de capa domain completa

Los features no tienen **use-cases**. La capa `domain/` solo contiene el contrato del repositorio. Los notifiers llaman directamente al repositorio. Es una simplificación válida para este tamaño de proyecto, pero limita la testabilidad de la lógica de negocio.

### 8.5 CampusModel sin freezed

`CampusModel` es la única entidad que no usa `@freezed`. No tiene `copyWith` ni `==` generados. Es un riesgo menor pero inconsistente con el resto.

### 8.6 Modelo PlaceModel compartido entre features

`PlaceModel` vive en `features/ai_chat/data/models/` pero es importado por `favorites`, `search_history` y `directions`. Si el feature `ai_chat` se extrae o se reestructura, los otros features quedan con imports rotos.

### 8.7 Sin soporte multi-entorno

No hay `flutter_dotenv`, `--dart-define` ni flavors de build. Cambiar de desarrollo a producción requiere editar `AppConfig.dart` manualmente.

### 8.8 Cobertura de tests mínima

Solo existe un test: `test/widget_test.dart` — verifica únicamente que la app arranca y muestra el texto "Punto Exacto". No hay tests unitarios de notifiers, repositorios ni datasources.

### 8.9 Tiles de OpenStreetMap sin caching

`flutter_map` descarga tiles directamente desde OpenStreetMap sin caching local. En condiciones de red débil (campus universitario con wifi saturada), la experiencia de navegación puede degradarse. No hay paquete tipo `flutter_map_tile_caching` configurado.

### 8.10 Acceso directo al repositorio desde rating_dialog

`rating_dialog.dart` hace `ref.read(ratingsRepositoryProvider)` directamente en el widget (línea 56) en lugar de pasar por un notifier. Es el único caso en la app donde no hay una capa `Notifier` entre el widget y el repositorio.

---

## 9. Problemas de organización que dificultan mantener el proyecto

Ordenados por impacto:

1. **URL de API hardcodeada** — Bloquea el despliegue en producción sin modificar código fuente. Es el problema de mayor impacto inmediato.
2. **PlaceModel acoplado a `ai_chat`** — Los features `favorites`, `directions` y `search_history` dependen de un modelo que vive dentro de otro feature. Un cambio en `PlaceModel` puede romper silenciosamente otros features.
3. **NavigationScreen monolítica (474 líneas)** — Lógica de brújula, GPS, gestos y mapa mezclados en un solo widget. Difícil de probar y de modificar sin introducir regresiones.
4. **Sin tests unitarios de lógica de negocio** — Los notifiers (`FavoritesNotifier`, `NavigationNotifier`, `AiChatNotifier`) concentran toda la lógica crítica pero no tienen tests.
5. **Sin soporte multi-entorno** — No hay forma de tener simultáneamente una build de desarrollo y una de producción sin editar código.
6. **Navegación imperativa sin router** — Con el crecimiento de la app (pantallas de incidencias, login, mis solicitudes) el `Navigator.push` anidado en widgets se volverá difícil de gestionar.
7. **ChatMessage sin serialización** — `ChatMessage` es una clase manual sin `fromJson`/`toJson`. Si se necesita persistir el historial de conversación localmente (caché offline), habrá que reescribirla.
8. **rating_dialog accede directamente al repositorio** — Inconsistente con el resto de la app. Si se necesita mostrar un spinner global o reintentar, no hay estado que observar.

---

## 10. Decisiones que debo tomar antes de agregar el módulo de Incidencias

> Este listado enumera las decisiones pendientes. No se propone ninguna solución específica.

1. **¿Se requerirá autenticación para todo el módulo de incidencias o solo para ciertas acciones?** Si es así, ¿cuándo y cómo aparece el flujo de login (Google Sign-In)?
2. **¿El token de autenticación (Sanctum) reemplazará o coexistirá con el `device_id` actual?** Los features existentes (favoritos, historial) usan `device_id` anónimo.
3. **¿Cómo se maneja la URL base por entorno?** Antes de lanzar el módulo de incidencias en producción hay que resolver el problema del `apiBaseUrl` hardcodeado.
4. **¿`PlaceModel` se mueve a `core/` o a un feature neutral?** La solución depende de si se acepta una carpeta `shared/` o se prefiere mantener el modelo dentro de `ai_chat`.
5. **¿Se adopta un router declarativo (go_router) antes de agregar más pantallas?** La pantalla de login, mis solicitudes y el flujo de varios pasos del asistente harán crecer el árbol de navegación de forma difícil de gestionar con solo `Navigator.push`.
6. **¿El flujo conversacional de varios pasos se manejará en el backend o en el cliente?** Si el cliente debe preservar el estado entre mensajes, `AiChatState` necesita un campo adicional; si el backend lleva el estado de sesión, se necesita un `session_id` en cada petición.
7. **¿Se necesita persistencia offline del historial de conversación?** Si sí, `ChatMessage` necesita serialización y probablemente un datasource local (Hive, SQLite).
8. **¿Cómo se adjunta la foto del DNI?** Implica selección de imagen (image_picker), codificación (base64 vs multipart) y posiblemente compresión. ¿Se añade en el campo de texto del chat o en una pantalla dedicada del flujo?
9. **¿Se necesita soporte para notificaciones push** (cuando el personal responde una incidencia)? Implicaría integrar `firebase_messaging` u otro servicio.
10. **¿Qué nivel de cobertura de tests se exige para el nuevo módulo?** La deuda técnica de tests existente puede copiarse al módulo de incidencias si no se establece un estándar antes de comenzar.
