# iMangas App

**iMangas** es una aplicación nativa desarrollada al más puro estilo **Apple**, creada con **Swift**, **SwiftUI** y **SwiftData** para gestionar una colección completa de mangas. Implementa concurrencia moderna con **async/await** para realizar peticiones a la API de mangas y utiliza el nuevo **WebKit** para navegación web integrada. Su diseño modular y eficiente prioriza rendimiento, claridad funcional y experiencia de usuario premium.

---

## 📸 Preview

<p align="center">
  <img src="Assets/InicioManga1.png" alt="Menu" width="300" style="margin-right: 20px;"/>
    <img src="Assets/InicioManga2.png" alt="Menu" width="300" style="margin-right: 20px;"/>
  <img src="Assets/MangaDetalle2.png" alt="Detalle" width="300"/>
    <img src="Assets/MangaDetalle2.png" alt="Detalle" width="300"/>
    <img src="Assets/MangaFavorites.png"  width="300"/>
    <img src="Assets/MangaGenre.png"  width="300"/>
    <img src="Assets/MangaSearch.png"  width="300"/>
    <img src="Assets/MangaSearchResult.png"  width="300"/>
</p>

---

## Características principales

### 📚 Gestión completa de mangas
La aplicación está organizada en **tres pestañas principales** accesibles desde una `TabView`.

---

### 🏠 Pestaña: Mangas
Esta sección es el panel principal donde se organiza el catálogo. Se compone de **cuatro apartados**:

| Sección | Descripción |
|----------|-------------|
| **Manga of the Day** | Muestra un manga destacado diariamente. |
| **Best Mangas** | Lista de los mangas mejor valorados según puntuación. |
| **All Mangas** | Explora todo el catálogo disponible. |
| **Recommended Mangas** | Recomendaciones basadas en relevancia y popularidad. |

Cada manga se presenta en una tarjeta visual. Al pulsar sobre uno se accede a su **pantalla de detalle**.

---

### ❤️ Pestaña: Favorites
Lista personalizada donde se guardan los mangas marcados como favoritos por el usuario.
- Al seleccionar un manga se accede a la **vista de detalle** completa.
- La información está sincronizada con `SwiftData` para persistencia local.

---

### 🔎 Pestaña: Search
Potente buscador divido en tres apartados:

| Sección | Función |
|----------|---------|
| **Genres** | Filtra por género (Acción, Romance, Fantasía, etc). |
| **Themes** | Filtra por temática narrativa. |
| **Demographics** | Filtra por demografía (Shonen, Seinen, Shojo, Josei, etc). |

Incluye también una **barra de búsqueda global** para encontrar mangas por nombre en tiempo real.

---

## 🪪 Pantalla de Detalle del Manga

Al seleccionar un manga se accede a una pantalla detallada con estructura avanzada:

### ✅ Cabecera
- Imagen de la **portada del manga**.
- Título principal.
- Lista de **géneros**.
- Descripción breve.
- **Toolbar superior** con:
  - Botón para **añadir a favoritos**.
  - Botón de navegación a la **página oficial del manga** usando WebKit (`SafariView` integrado).

---

### 🧩 Sección: Information
`GroupBox` con:
- Título del manga.
- Descripción extendida.
- Botón **"Read more"** que abre un `sheet` con la descripción completa.

### 🧩 Sección: Background
`GroupBox` con:
- Información adicional sobre el contexto del manga.
- Botón **"Read more"** para mostrar más información.

---

### ⚙️ Sección: Technical Sheet
Ficha técnica detallada:

| Campo | Descripción |
|--------|-------------|
| Story & Art | Autor o mangaka responsable. |
| Title (Japanese) | Título original en japonés. |
| Title (English) | Título en inglés. |
| Themes | Temáticas principales. |
| Demographics | Público objetivo. |
| Date | Fecha de inicio, fin y estado (Finalizado/En emisión). |
| Rating | Puntuación del manga. |

---

## Flujo de la aplicación

1. **Vista principal (Mangas)**  
   Explora el catálogo dividido por secciones dinámicas.

2. **Detalle del manga**  
   Visualiza información avanzada del manga con navegación externa integrada.

3. **Favoritos**  
   Guarda y consulta mangas favoritos de forma persistente.

4. **Búsqueda avanzada**  
   Filtrado inteligente por género, demografía o tema, y búsqueda por nombre.

---

## Tecnologías y herramientas

- **Lenguaje**: Swift 5+
- **Interfaz**: SwiftUI
- **Persistencia local**: SwiftData
- **Networking**: async/await + API REST
- **Navegación Web**: WebKit / SafariView
- **Arquitectura**: Modular, basada en ViewModels y servicios
- **Componentes UI**:
  - `LazyVGrid` para listado principal
  - `GroupBox` para agrupación informativa
  - `NavigationStack` para navegación jerárquica
  - `.sheet` para modales informativos

---

## Capturas de pantalla

> Añade aquí las capturas cuando estén disponibles:

| Home | Detail | Favorites | Search |
|------|--------|-----------|--------|
| ![Home](ruta_img_1) | ![Detail](ruta_img_2) | ![Favorites](ruta_img_3) | ![Search](ruta_img_4) |

---

## Requisitos

- iOS 17+
- Xcode 15+
- Conexión a Internet (para carga de datos API)

---

## Resumen técnico

**iMangas** es una solución moderna, elegante y nativa para gestionar colecciones de mangas. Construida con la pila tecnológica más reciente de Apple (SwiftUI + SwiftData + async/await + WebKit), ofrece fluidez, escalabilidad y una experiencia profesional en su arquitectura y diseño.
