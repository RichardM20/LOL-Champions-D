# LOL Champions D

Aplicación web y móvil hecha con Flutter para explorar los campeones de League of Legends (PC): su clase, dificultad, estadísticas, historia, habilidades y skins.

[Ver demo en video](https://drive.google.com/file/d/15Dn1JWXPD_3JxRDXjwHIC4ZQ3ZgULAKq/view?usp=sharing)

## Funciones

- Lista de campeones con búsqueda por nombre.
- Filtro por línea: Top, Mid, Bot y Jungle.
- Detalle de cada campeón con sus habilidades y todas sus skins.
- Diseño adaptado a teléfonos, tablets y escritorio.
- En el navegador, cada campeón tiene su propio enlace, como `/#/champions/Ahri`, y el botón atrás funciona.
- Carrusel con dedo, ratón, rueda o flechas del teclado. Enter abre el campeón.
- Se puede instalar desde el navegador en el teléfono o la computadora.
- Aviso y botón para reintentar cuando no hay conexión.

## Cómo ejecutarla

Requiere Flutter 3.29 o posterior. No hace falta ninguna clave de API.

```bash
flutter pub get
flutter run            # teléfono o emulador
flutter run -d chrome  # navegador
```

Para revisar el código y correr las pruebas:

```bash
flutter analyze --no-fatal-infos
flutter test
```

## Publicar la versión web

El workflow `.github/workflows/web.yml` compila la app y la publica en GitHub Pages con cada cambio en `main`. Solo hay que elegir una vez **GitHub Actions** como fuente en Settings > Pages. Para otro hosting:

```bash
flutter build web --release --no-web-resources-cdn
```

El resultado queda en `build/web`. Si la app no va en la raíz del dominio, agrega `--base-href /carpeta/`.

La música de fondo solo suena en la app móvil, porque los navegadores la bloquean hasta el primer toque.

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
| `lib/app` | Rutas, inyección de dependencias, tamaños por pantalla, colores, fuentes y sonido |

Una petición sigue este camino: página, cubit, caso de uso, repositorio y servicio. El repositorio convierte cualquier problema en un `Failure`, y la página decide qué mensaje mostrar.

Cambios habituales:

- **Agregar una línea al filtro:** un valor nuevo en el enum `Lane`. La pestaña aparece sola.
- **Cambiar la fuente de datos:** otra implementación de `ChampionRepository`, registrada en `lib/app/dependencies/injection.dart`.
- **Ajustar el diseño a otra pantalla:** `lib/app/utils/layout.dart` tiene todas las reglas de tamaño.
- **Cambiar el idioma de los datos:** `DataDragonConfig.language`.

Paquetes principales: [flutter_bloc](https://pub.dev/packages/flutter_bloc), [get_it](https://pub.dev/packages/get_it), [go_router](https://pub.dev/packages/go_router), [http](https://pub.dev/packages/http) y [audioplayers](https://pub.dev/packages/audioplayers).

## Alcance

La idea inicial incluía los datos de la cuenta del jugador, como maestrías, partidas y rango. Quedó fuera porque la API de League of Legends: Wild Rift no está disponible para uso público.

## Contribuir

Las propuestas y los pull requests son bienvenidos. En mi perfil de GitHub están mis redes para contactarme.

## Aviso

LOL Champions D no está avalada por Riot Games ni refleja las opiniones de Riot Games. League of Legends es una marca de Riot Games, Inc.
