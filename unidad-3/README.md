# Diseño técnico de una aplicación móvil multiplataforma para un contexto real

## Información del estudiante

* **Nombre:** Julian David Restrepo Montes
* **Asignatura:** Lenguaje de Computación para Móviles
* **Unidad:** Unidad 3 - Desarrollo web multiplataforma orientado a dispositivos móviles
* **Fecha:** 28/05/2026

---

# 1. Descripción del problema

La institución educativa necesita una aplicación móvil que permita a los estudiantes consultar información académica, registrar evidencias mediante fotografías y acceder a contenido incluso cuando no tengan conexión estable a internet.

Actualmente, gran parte de la información académica se comparte mediante diferentes canales, generando dificultades de organización, pérdida de mensajes y poca centralización de la información.

La solución propuesta consiste en desarrollar una aplicación móvil intuitiva orientada principalmente a estudiantes, donde puedan consultar materias, actividades, calificaciones y registrar evidencias de trabajos mediante fotografías. Además, la aplicación servirá como apoyo para los docentes, permitiendo mantener organizada la información académica dentro de una sola plataforma.

La aplicación estará diseñada para funcionar en dispositivos Android, iOS y navegadores web, permitiendo acceso multiplataforma mediante una única base de código desarrollada en Flutter.

Además, la solución estará optimizada para dispositivos de gama media o baja y contará con soporte offline mediante almacenamiento local, garantizando el acceso a la información incluso cuando no exista conectividad a internet.


## Público objetivo

* Estudiantes de la institución educativa.
* Docentes encargados del seguimiento académico.

## Escenarios principales de uso

* Consulta de actividades académicas.
* Consulta de calificaciones y materias.
* Registro de evidencias mediante fotografías.
* Acceso a información sin conexión a internet.
* Organización de actividades académicas desde dispositivos móviles.

---

# 2. Historias de usuario

| Prioridad | Historia de usuario                                                                                                                |
| --------- | ---------------------------------------------------------------------------------------------------------------------------------- |
| Alta      | Como estudiante, quiero consultar mis actividades académicas, para organizar mejor mis tareas y responsabilidades.                 |
| Alta      | Como estudiante, quiero acceder a la información incluso sin conexión a internet, para consultar actividades en cualquier momento. |
| Alta      | Como estudiante, quiero subir evidencias mediante fotografías, para demostrar la realización de trabajos académicos.               |
| Media     | Como estudiante, quiero consultar mis calificaciones y materias, para realizar seguimiento a mi proceso académico.                 |
| Media     | Como docente, quiero visualizar las evidencias enviadas por los estudiantes, para mantener organizadas las actividades académicas. |

---

# 3. Matriz comparativa de enfoques técnicos

| Criterio                             | PWA                                  | Capacitor / Cordova    | Nativo Android/iOS                       | Flutter                  |
| ------------------------------------ | ------------------------------------ | ---------------------- | ---------------------------------------- | ------------------------ |
| Costo de desarrollo                  | Bajo                                 | Medio                  | Alto                                     | Medio                    |
| Reutilización de código              | Alta                                 | Alta                   | Baja                                     | Alta                     |
| Acceso a cámara y GPS                | Limitado                             | Bueno                  | Excelente                                | Excelente                |
| Funcionamiento offline               | Limitado                             | Bueno                  | Excelente                                | Excelente                |
| Rendimiento en dispositivos modestos | Medio                                | Bueno                  | Excelente                                | Excelente                |
| Facilidad de mantenimiento           | Alta                                 | Media                  | Baja                                     | Alta                     |
| Publicación e instalación            | Limitada                             | Buena                  | Excelente                                | Excelente                |
| Tiempo de desarrollo                 | Bajo                                 | Medio                  | Alto                                     | Medio                    |
| Limitaciones principales             | Dependencia del navegador y conexión | Dependencia de plugins | Desarrollo separado para cada plataforma | Aplicaciones más pesadas |

## Decisión final

Después de comparar los diferentes enfoques de desarrollo móvil, se selecciona Flutter como tecnología principal para el desarrollo de la aplicación.

No se selecciona una Progressive Web App (PWA) debido a que este enfoque funciona principalmente como una aplicación web y puede presentar limitaciones relacionadas con el acceso a funcionalidades nativas del dispositivo y el soporte offline en determinados escenarios.

El desarrollo nativo ofrece excelente rendimiento, pero implica mayor costo y tiempo de desarrollo, ya que se deben crear aplicaciones independientes para Android y iOS.

Capacitor o Cordova permiten reutilización de código mediante tecnologías web; sin embargo, dependen de múltiples plugins externos y su rendimiento puede verse afectado en dispositivos de gama media o baja.

Flutter fue seleccionado porque permite desarrollar aplicaciones multiplataforma con una sola base de código, ofrece buen rendimiento, soporte offline y acceso sencillo a funcionalidades nativas como cámara, geolocalización y almacenamiento local mediante SQLite.

Además, Flutter facilita el mantenimiento de la aplicación y ofrece una experiencia cercana a una aplicación nativa.

---

# 4. Selección tecnológica

La solución será desarrollada utilizando Flutter como framework principal y SQLite como sistema de almacenamiento local.

## Tecnologías seleccionadas

* Flutter
* SQLite
* API REST
* Plugins de cámara y geolocalización

## Justificación técnica

Flutter permite desarrollar aplicaciones móviles multiplataforma con buen rendimiento y una única base de código, reduciendo costos y tiempos de desarrollo.

La integración con SQLite permitirá almacenar información localmente para garantizar funcionamiento offline, aspecto importante debido a las condiciones de conectividad limitada planteadas en el problema.

Además, Flutter ofrece integración sencilla con funcionalidades nativas del dispositivo mediante plugins oficiales y comunitarios ampliamente utilizados, permitiendo implementar cámara, GPS y notificaciones de forma eficiente.

La tecnología también presenta buena escalabilidad y facilidad de mantenimiento para futuras mejoras de la aplicación.

---

# 5. Arquitectura mínima viable

La aplicación será desarrollada utilizando una arquitectura básica por componentes, permitiendo separar la interfaz de usuario, la lógica de negocio y el acceso a datos.

## Componentes principales

### Interfaz de usuario

## Diagrama básico de arquitectura

![Diagrama de arquitectura](imagenes/diagra.png)

La interfaz será desarrollada en Flutter y estará compuesta por diferentes pantallas adaptadas a dispositivos móviles y navegadores web.

### Pantallas principales

* Pantalla de inicio de sesión.
* Pantalla principal de actividades académicas.
* Pantalla de materias y calificaciones.
* Pantalla de carga de evidencias fotográficas.
* Pantalla de perfil del estudiante.

### Servicio de API REST

La aplicación consumirá información desde una API REST para obtener actividades académicas, materias y datos del estudiante.

### Módulo de almacenamiento local

Se utilizará SQLite para almacenar información localmente y permitir funcionamiento offline cuando no exista conexión a internet.

### Módulo de cámara

La aplicación utilizará plugins de Flutter para acceder a la cámara del dispositivo y permitir el registro de evidencias mediante fotografías.

### Módulo de geolocalización

La aplicación podrá registrar ubicación GPS de manera opcional para asociar evidencias académicas con una ubicación específica.

### Backend o API simulada

Se utilizará una API REST simulada para pruebas y consumo de información académica.

## Diagrama básico de arquitectura

```text
┌──────────────────────────┐
│      Usuario móvil       │
└────────────┬─────────────┘
             │
             ▼
┌──────────────────────────┐
│   Interfaz Flutter UI    │
└────────────┬─────────────┘
             │
 ┌───────────┼───────────┐
 │           │           │
 ▼           ▼           ▼
API REST   SQLite     Plugins
            Local     Cámara/GPS
```

---

# 6. Consideraciones móviles

La propuesta tecnológica fue diseñada teniendo en cuenta las restricciones y necesidades propias del entorno móvil.

## Conectividad limitada

La aplicación implementará almacenamiento local mediante SQLite para permitir acceso a información incluso cuando el dispositivo no tenga conexión estable a internet.

## Bajo consumo de datos

El almacenamiento local reducirá la necesidad de descargar información constantemente desde la API REST, disminuyendo el consumo de datos móviles.

## Rendimiento en dispositivos modestos

Flutter ofrece buen rendimiento en dispositivos Android y iOS de gama media o baja gracias a su compilación nativa y optimización gráfica.

## Experiencia de usuario

La interfaz será sencilla, intuitiva y adaptable a pantallas pequeñas para facilitar la navegación del estudiante.

## Permisos del dispositivo

La aplicación solicitará permisos únicamente para funcionalidades necesarias como cámara y geolocalización.

## Seguridad básica

La información almacenada localmente será utilizada únicamente para funcionalidades académicas y acceso temporal offline.

---

# 7. Riesgos y limitaciones

| Riesgo                                           | Impacto                                                  | Estrategia de mitigación                                         |
| ------------------------------------------------ | -------------------------------------------------------- | ---------------------------------------------------------------- |
| Fallos de conexión a internet                    | El estudiante no puede consultar información actualizada | Implementar almacenamiento local y sincronización posterior      |
| Pérdida de información local                     | El usuario podría perder actividades almacenadas         | Realizar sincronización periódica con la API                     |
| Limitaciones de almacenamiento en el dispositivo | Posible bajo rendimiento en algunos dispositivos         | Optimizar almacenamiento y tamaño de imágenes                    |
| Permisos denegados de cámara o GPS               | Algunas funcionalidades no estarán disponibles           | Solicitar permisos correctamente y mostrar mensajes informativos |
| Diferencias entre plataformas                    | Posibles cambios visuales entre Android, iOS y web       | Realizar pruebas multiplataforma durante el desarrollo           |

---

# 8. Diagramas e imágenes

Los diagramas de arquitectura y capturas de pantalla de la aplicación serán almacenados dentro de la carpeta:

```text
unidad-3/imagenes
```

---

# 9. Resultado esperado

La solución propuesta permitirá centralizar la información académica mediante una aplicación móvil multiplataforma desarrollada en Flutter, ofreciendo acceso a actividades, materias y evidencias académicas incluso en condiciones de conectividad limitada.

La integración de SQLite permitirá funcionamiento offline, mientras que el acceso a funcionalidades nativas como cámara y geolocalización mejorará la experiencia del usuario y facilitará el seguimiento académico.

La propuesta busca ofrecer una solución mantenible, escalable y optimizada para dispositivos móviles Android, iOS y navegadores web.

