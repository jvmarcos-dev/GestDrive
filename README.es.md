# GestDrive - Sistema de Gestión para Autoescuelas

Un software de gestión completo diseñado para autoescuelas. Construido con una arquitectura de **Single Page Application (SPA)** renderizada en el cliente mediante Vanilla JS, consumiendo una **API RESTful propia** programada en PHP 8.

> 🇬🇧 [Read this README in English](README.md)

---

## Demo y Documentación
- **Demo en Vivo:** [GestDrive App](https://juanvalentin.alwaysdata.net/50/)
- **Arquitectura Técnica:** Para un análisis en profundidad de los flujos de usuario, triggers de base de datos y requisitos funcionales, lee la [Documentación Detallada (PDF)](./docs/Diseño%20de%20la%20aplicación%20WEB%20-%20Juan%20Valentín%20Marcos%20Argandoña.pdf).

---

## Vistas del Sistema

| 1. Dashboard del Administrador | 2. Ficha de Alumno (Vista Admin) |
| :---: | :---: |
| <img src="imagenes/screenshots/admin_dashboard.png" width="600"> | <img src="imagenes/screenshots/student_profile.png" width="600"> |
| **3. Búsqueda Asíncrona** | **4. Panel del Alumno** |
| <img src="imagenes/screenshots/student_search.png" width="600"> | <img src="imagenes/screenshots/student_panel.png" width="600"> |

---

## Características Técnicas Principales

- **Arquitectura SPA & Client-Side Rendering (CSR):** El frontend está completamente desacoplado. El DOM se construye de forma dinámica mediante JavaScript nativo iterando sobre los datos recibidos del servidor, garantizando una navegación fluida sin recargas de página.
- **Desarrollo de API RESTful (PHP):** Lógica de backend estructurada en *endpoints* independientes que devuelven respuestas estrictas en formato JSON (`application/json`) con validación de sesión por tokens.
- **Control de Acceso Basado en Roles (RBAC):** Paneles de control distintos para Administradores y Alumnos, validado tanto en el cliente como en cada endpoint del servidor.
- **Implementación de Debounce:** Creación de un *timeout* personalizado para la búsqueda en vivo de alumnos (consultas SQL `LIKE` a través de la API) para evitar la sobrecarga de peticiones al servidor en el evento `oninput`.
- **Flujo de Trabajo Automatizado:** Herramienta de administrador para generar calendarios de reservas semanales mediante cursores SQL. 

---

## Arquitectura de Base de Datos

La lógica de negocio principal se gestiona directamente en la base de datos para garantizar la integridad de los datos:

- **Procedimientos Almacenados:** Utilizados para validaciones complejas (ej. `RESERVAR` valida el saldo del alumno, solapamiento de horarios y límite de reservas activas antes de insertar el registro).
- **Triggers (Disparadores):** Gestión automatizada de saldos (ej. `RESTAR_SALDO` descuenta una clase al hacer una reserva, `SUMAR_SALDO` devuelve la clase si la cancelación se realiza con más de 48h de antelación).
- **Integridad Relacional:** Separación estricta entre `clases_practicas` (disponibilidad) y `reservas` (transacciones) para mantener un historial preciso.

<img src="imagenes/screenshots/sql_diagram.jpg" width="320">

---

## Tecnologías Utilizadas

| Capa | Tecnología |
|-------|-----------|
| Frontend | HTML5, CSS3, Vanilla JS, jQuery (AJAX) |
| Backend (API) | PHP 8 |
| Base de Datos | MySQL (AlwaysData) |
| Control de Versiones| Git y GitHub |
| Infraestructura | Docker, Docker Compose, Caddy (Oracle Cloud VPS) |

---

## Instalación y Despliegue

### Opción A — Docker (Recomendado)
1. Clona el repositorio:
   ```bash
   git clone https://github.com/jvmarcos-dev/GestDrive.git
   cd GestDrive
   ```
2. Crea tu archivo de variables de entorno a partir de la plantilla y pon tus propias contraseñas:
   ```bash
   cp .env.example .env
   ```
3. Crea la red compartida para el reverse proxy (solo la primera vez):
   ```bash
   docker network create web
   ```
4. Construye y levanta los contenedores (PHP 8.3 + Apache y MySQL 8 con importación automática del SQL):
   ```bash
   docker compose up -d --build
   ```

### Opción B — Servidor Local (XAMPP / WAMP)
1. Clona el repositorio en tu carpeta web local (`htdocs` / `www`).
2. Crea una base de datos llamada `juanvalentin_gestdrive` e importa `db/gestdrive.sql` desde phpMyAdmin.
3. Copia `ficheros/conexion.example.php` a `ficheros/conexion.php` y configura tus credenciales.
4. Abre `http://localhost` en tu navegador.

**Credenciales de Prueba:**
- Administrador: `00000000a` / `1234`
- Alumno: `88990011R` / `1234`

---

## Autor

**Juan Valentín Marcos Argandoña**

- LinkedIn: [Juan Valentín Marcos Argandoña](https://www.linkedin.com/in/juan-valentin-marcos-argando%C3%B1a/)
- GitHub: [@jvmarcos-dev](https://github.com/jvmarcos-dev)