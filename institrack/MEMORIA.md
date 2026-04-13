# MEMORIA TÉCNICA — InstiTrack

**Proyecto Final: Prototipo Funcional en Flutter**  
**Autor:** Pablo  
**Curso:** 2º de FP  
**Fecha de entrega:** Febrero 2025  

---

## 1. Definición de Requisitos Visuales

### Objetivo de la Interfaz Original
InstiTrack nació como respuesta a una necesidad real del entorno estudiantil: la dispersión de herramientas de gestión académica. El diseño original en Figma planteaba una aplicación limpia y funcional que centralizara horarios, tareas, recordatorios y logros en un único punto de acceso.

### Guía de Estilo Aplicada

| Elemento | Valor |
|---|---|
| Color primario | `#1B8A8A` (Teal/Turquesa) |
| Color primario oscuro | `#146B6B` |
| Color de acento | `#2AADAD` |
| Fondo claro | `#F5F7F7` |
| Superficie | `#FFFFFF` |
| Texto principal | `#1A2E2E` |
| Texto secundario | `#6B8080` |
| Error / Cerrar sesión | `#E53935` |
| Éxito | `#43A047` |

**Tipografía:** Sistema nativo de Flutter (`TextTheme` con escala Material 3), con pesos variables (400, 500, 600, 700) y `letterSpacing` para consistencia.

**Espaciados:** Padding de 16dp horizontal estándar, 8-12dp entre elementos internos de tarjetas, bordes redondeados de 12-16dp.

### Pantallas Diseñadas
1. **Bienvenida** — Introducción a la app con características principales
2. **Login** — Autenticación con email y contraseña
3. **Registro** — Creación de cuenta con validación de campos
4. **Home/Dashboard** — Logros, notas, progreso y acciones rápidas
5. **Horario** — Vista semanal de clases por día
6. **Calendario** — Vista mensual con eventos académicos
7. **Perfil** — Datos del usuario y ajustes de configuración

---

## 2. Tabla de Implementación

### Componentes Mantenidos Idénticos al Diseño Original

| Componente | Estado | Descripción |
|---|---|---|
| Color primario teal `#1B8A8A` | ✅ Idéntico | Aplicado como `ColorScheme.primary` en `ThemeData` |
| Barra de navegación inferior con 4 tabs | ✅ Idéntico | Casa, Horario (Alarma), Calendario, Perfil |
| Pantalla de perfil con toggles | ✅ Idéntico | Notificaciones, Modo Oscuro, Calendario sincronizado |
| Botón rojo de cerrar sesión | ✅ Idéntico | `ElevatedButton` con `backgroundColor: AppColors.error` |
| Calendario de Febrero 2025 con eventos | ✅ Idéntico | Días 10, 12, 14 destacados con eventos originales |
| Panel de logros con progreso | ✅ Idéntico | Mismos 3 logros: 5, 10 y 20 tareas |
| Panel de notas con contador | ✅ Idéntico | Contador de notas + botón añadir |
| Sección "Tu Progreso" | ✅ Idéntico | Puntos Totales y Tareas Completadas |
| Header degradado teal | ✅ Idéntico | Presente en Welcome, Login y Registro |
| Vista semanal de horario | ✅ Idéntico | 5 días laborables con selector interactivo |

### Componentes Modificados Respecto al Diseño

| Componente | Cambio | Justificación |
|---|---|---|
| Pantalla de bienvenida | Añadidas animaciones de entrada (fade + slide) | Mejorar la primera impresión y percepción de fluidez. En Figma esto era estático. |
| Selector de curso en registro | Dropdown en lugar de campo de texto libre | Evitar errores de entrada y asegurar consistencia de datos. Un campo libre generaría inconsistencias. |
| Notas en HomeScreen | Grid 2 columnas en lugar de lista | Aprovecha mejor el espacio vertical en móvil y es más visual para notas cortas. |
| Sombras en tarjetas | Simplificadas (elevation: 2 en lugar de sombras múltiples) | Las sombras complejas de Figma generan artefactos visuales y pérdida de rendimiento en móvil. |
| Horario semanal | Añadidas columnas de profesor y aula | El diseño original solo mostraba materia y hora; se enriqueció para mayor utilidad. |
| Configuración por asignatura | Implementada como BottomSheet deslizable | Un modal deslizable es más natural al tacto que una pantalla nueva para este tipo de ajustes. |
| Avatar de perfil | Inicial del nombre en lugar de imagen | Sin sistema de carga de imágenes implementado, la inicial es una solución elegante y funcional. |

---

## 3. Desarrollo y Reevaluación

### Cambios Introducidos Durante el Desarrollo

#### 3.1 Modo Oscuro Funcional
El diseño original de Figma solo incluía la versión clara. Durante el desarrollo se implementó un `darkTheme` completo en `ThemeData` con un paleta coherente (`#0D1F1F` fondo, `#1A3333` superficie). El toggle en perfil usa `SharedPreferences` para persistir la preferencia entre sesiones, lo que era inviable sin código.

**Decisión:** Añadir el modo oscuro completo eleva significativamente la calidad del prototipo sin alejarse del diseño original, ya que el toggle ya estaba previsto en la pantalla de perfil.

#### 3.2 Persistencia con SharedPreferences
El diseño no contemplaba ningún mecanismo de persistencia (es una herramienta de diseño). Se implementó `SharedPreferences` para:
- Recordar si el usuario ha iniciado sesión (`isLoggedIn`)
- Guardar nombre y curso del usuario
- Persistir preferencias de notificaciones, modo oscuro y sincronización

**Decisión técnica:** `SharedPreferences` es suficiente para un prototipo sin backend. Usar `sqflite` o `Hive` habría sido sobre-ingeniería para este alcance.

#### 3.3 Sistema de Logros Reactivo
En el diseño original los logros eran elementos visuales estáticos. Se implementó un sistema funcional donde completar tareas (botón en AppBar del Home) desbloquea logros progresivamente con feedback visual mediante `SnackBar`. Esto hace el prototipo genuinamente interactivo.

#### 3.4 Validación de Formularios
Los formularios de login y registro incluyen validación en tiempo real mediante `Form` + `TextFormField.validator`. El diseño no especificaba esta lógica, pero es esencial para una UX correcta. Se valida: formato de email, longitud mínima de contraseña, coincidencia de contraseñas, y aceptación de términos.

#### 3.5 Navegación de Sesión
Se implementó un flujo de navegación de sesión completo:
- `WelcomeScreen` → `LoginScreen` / `RegisterScreen` → `MainScaffold`
- Logout limpia la sesión y vuelve a `WelcomeScreen`
- El `initialRoute` depende del estado de sesión persistido

---

## 4. Dificultades en el Traslado de Figma a Flutter

### 4.1 Gestión del Tema Global
**Dificultad:** Figma permite aplicar colores y estilos de forma directa y visual. En Flutter, replicar este sistema mediante `ThemeData` requiere entender la jerarquía de componentes y cuáles respetan el tema vs. cuáles necesitan configuración explícita.

**Solución:** Se creó un archivo dedicado `lib/theme/app_theme.dart` con la clase `AppTheme` que define tanto `lightTheme` como `darkTheme`, y la clase `AppColors` con todas las constantes de color. Esto facilita el mantenimiento y la consistencia.

### 4.2 El Calendario sin Librería Externa
**Dificultad:** Figma muestra un calendario como elemento visual simple. En Flutter, implementar un calendario interactivo desde cero requiere calcular manualmente el primer día de la semana, los días del mes, y gestionar el estado de selección.

**Solución:** Se implementó un `GridView.builder` con lógica de `DateTime` para calcular `firstWeekDay` y `daysInMonth`. Se descartó `table_calendar` (librería popular) para mantener dependencias mínimas y control total sobre el diseño.

### 4.3 Layouts Responsivos
**Dificultad:** En Figma los elementos tienen posición fija (x, y, width, height absolutas). En Flutter, los layouts son relativos y deben adaptarse a diferentes tamaños de pantalla.

**Solución:** Uso exclusivo de `Expanded`, `Flexible`, `SizedBox` con `double.infinity`, y `SingleChildScrollView` para pantallas con contenido variable. Se evitaron anchos y alturas fijas donde no era necesario.

### 4.4 Sombras y Efectos Visuales
**Dificultad:** Figma permite capas de sombra complejas con múltiples offsets, blur y spread. Flutter limita esto a `BoxShadow` con parámetros más simples, y las sombras complejas generan pérdida de rendimiento.

**Solución:** Se simplificaron las sombras usando `Card` con `elevation: 2` y `cardShadow` semitransparente. El resultado visual es limpio y consistente, aunque menos elaborado que en Figma.

### 4.5 Navegación y Gestión de Estado
**Dificultad:** El diseño mostraba pantallas estáticas sin contemplar el flujo de navegación ni cómo compartir estado entre pantallas (ej. el nombre de usuario entre Login y Perfil).

**Solución:** Se usó `SharedPreferences` para datos persistentes y `StatefulWidget` con `setState` para estado local. Para la comunicación entre pantallas se usaron `callbacks` (ej. `onThemeToggle` del `MainScaffold` al `ProfileScreen`). Para un proyecto más grande se consideraría `Provider` o `Riverpod`.

---

## 5. Decisiones Técnicas Justificadas

| Decisión | Alternativas Consideradas | Justificación |
|---|---|---|
| `StatefulWidget` + `setState` para gestión de estado | `Provider`, `Riverpod`, `BLoC` | Para un prototipo de este tamaño, la complejidad adicional de gestores de estado externos no está justificada. El código es más legible. |
| `SharedPreferences` para persistencia | `SQLite/sqflite`, `Hive`, `Isar` | Suficiente para los datos de este prototipo (booleanos y strings). Las bases de datos relacionales serían sobre-ingeniería. |
| `IndexedStack` en `MainScaffold` | `PageView`, reconstruir widget en cada tab | `IndexedStack` mantiene el estado de cada tab al navegar (no se reconstruyen), mejorando la experiencia de usuario. |
| Calendario implementado manualmente | `table_calendar`, `syncfusion_flutter_calendar` | Control total sobre el diseño, sin dependencias externas innecesarias, y el resultado visual es fiel al diseño original. |
| Material 3 (`useMaterial3: true`) | Material 2 | Material 3 ofrece componentes más modernos que se alinean mejor con el estilo visual del diseño original. |
| Arquitectura modular por pantallas | Archivo único, arquitectura por tipo de widget | Facilita el mantenimiento, la navegación del código y la escalabilidad futura. |

---

## 6. Conclusiones

La traducción de InstiTrack de Figma a Flutter ha sido un proceso de adaptación continua donde el diseño original ha servido como guía visual y conceptual, pero la implementación ha requerido decisiones técnicas propias del framework.

Los aspectos más satisfactorios del resultado final son:
- **Fidelidad visual alta**: El color teal `#1B8A8A`, las tarjetas redondeadas y la barra de navegación inferior reproducen fielmente la identidad visual del diseño.
- **Funcionalidad real**: El prototipo no es solo una maqueta navegable; el sistema de logros, las notas, el calendario y los ajustes funcionan de verdad.
- **Código limpio y modular**: La separación por pantallas, el tema centralizado y los widgets reutilizables hacen el código mantenible.

La mayor lección aprendida es que el traslado de diseño a código no es una transcripción, sino una **interpretación técnica** donde se mantiene la esencia visual adaptando la implementación a las posibilidades y restricciones del framework.
