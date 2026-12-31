# LOL Champions D

Aplicación hecha con Flutter para explorar los campeones de League of Legends (PC): su clase, dificultad, estadísticas, historia, habilidades y skins.

[Ver demo en video](https://drive.google.com/file/d/15Dn1JWXPD_3JxRDXjwHIC4ZQ3ZgULAKq/view?usp=sharing)

## Funciones

- Lista de campeones con búsqueda por nombre.
- Filtro por línea: Top, Mid, Bot y Jungle.
- Detalle de cada campeón con sus habilidades y todas sus skins.
- Diseño adaptado a teléfonos, tablets y escritorio.
- Aviso y botón para reintentar cuando no hay conexión.

## Cómo ejecutarla

Requiere Flutter 3.29 o posterior. No hace falta ninguna clave de API.

```bash
flutter pub get
flutter run
```

Para revisar el código y correr las pruebas:

```bash
flutter analyze --no-fatal-infos
flutter test
```

## Datos

Los datos y las imágenes vienen de [Data Dragon](https://developer.riotgames.com/docs/lol#data-dragon), el servicio público de Riot Games, y se muestran en inglés tal como se reciben.

- La app consulta la última versión publicada una vez por sesión. Si esa consulta falla, usa la versión fija de `DataDragonConfig.fallbackVersion`.
- Data Dragon no indica en qué línea juega cada campeón. El filtro es una aproximación: cada línea descarta las clases poco comunes en ella. Las reglas están en `lib/domain/models/lane.dart`.
- Algunas descripciones de habilidades traen valores sin resolver, como `{{ qdamage }}`, porque Data Dragon los publica así.

## Arquitectura

El código sigue una arquitectura limpia. La capa `domain` no depende de `data` ni de `presentation`.

| Carpeta | Responsabilidad |
| --- | --- |
| `lib/domain` | Modelos, contrato del repositorio y casos de uso |
| `lib/data` | Peticiones HTTP, lectura del JSON e implementación del repositorio |
| `lib/presentation` | Cubits, páginas y widgets |
| `lib/app` | Rutas, inyección de dependencias, colores, fuentes y sonido |

Una petición sigue este camino: página, cubit, caso de uso, repositorio y servicio. El repositorio convierte cualquier problema en un `Failure`, y la página decide qué mensaje mostrar.

Cambios habituales:

- **Agregar una línea al filtro:** un valor nuevo en el enum `Lane`. La pestaña aparece sola.
- **Cambiar la fuente de datos:** otra implementación de `ChampionRepository`, registrada en `lib/app/dependencies/injection.dart`.
- **Cambiar el idioma de los datos:** `DataDragonConfig.language`.

Paquetes principales: [flutter_bloc](https://pub.dev/packages/flutter_bloc), [get_it](https://pub.dev/packages/get_it), [go_router](https://pub.dev/packages/go_router), [http](https://pub.dev/packages/http), [flutter_screenutil](https://pub.dev/packages/flutter_screenutil) y [audioplayers](https://pub.dev/packages/audioplayers).

## Alcance

La idea inicial incluía los datos de la cuenta del jugador, como maestrías, partidas y rango. Quedó fuera porque la API de League of Legends: Wild Rift no está disponible para uso público.

## Contribuir

Las propuestas y los pull requests son bienvenidos. En mi perfil de GitHub están mis redes para contactarme.

## Aviso

LOL Champions D no está avalada por Riot Games ni refleja las opiniones de Riot Games. League of Legends es una marca de Riot Games, Inc.
