# GestDrive - Driving School Management System

A comprehensive management software designed for driving schools. Built with a client-rendered **Single Page Application (SPA)** architecture using Vanilla JS, consuming a **custom RESTful API** programmed in PHP 8.

> 🇪🇸 [Leer este README en Español](README.es.md)

---

## 🚀 Demo & Documentation
- 🔗 **Live Demo:** [GestDrive App](https://juanvalentin.alwaysdata.net/50/)
- 📄 **Technical Architecture:** For an in-depth look at user flows, database triggers, and functional requirements, read the [Detailed Documentation (PDF)](./docs/Diseño%20de%20la%20aplicación%20WEB%20-%20Juan%20Valentín%20Marcos%20Argandoña.pdf).

---

## 📸 System Views

| 1. Admin Dashboard | 2. Student Profile (Admin View) |
| :---: | :---: |
| <img src="imagenes/screenshots/admin_dashboard.png" width="600"> | <img src="imagenes/screenshots/student_profile.png" width="600"> |
| **3. Asynchronous Search** | **4. Student Panel** |
| <img src="imagenes/screenshots/student_search.png" width="600"> | <img src="imagenes/screenshots/student_panel.png" width="600"> |

---

## 🧠 Core Technical Features

- **SPA Architecture & Client-Side Rendering (CSR):** The frontend is completely decoupled. The DOM is dynamically built using native JavaScript by iterating over the data received from the server, ensuring smooth navigation without full-page reloads.
- **RESTful API Development (PHP):** Backend logic structured into independent *endpoints* that return strict responses in JSON format (`application/json`) with token-based session validation.
- **Role-Based Access Control (RBAC):** Distinct security systems and control panels for Administrators and Students, validated both on the client side and at every server endpoint.
- **Debounce Implementation:** Creation of a custom *timeout* (debounce) for the live student search (SQL `LIKE` queries via the API) to prevent server request overload on the `oninput` event.
- **Automated Workflow:** Administrator tool to generate weekly booking calendars using SQL cursors. 

---

## 💾 Database Architecture

The core business logic is managed directly at the database level to ensure data integrity:

- **Stored Procedures:** Used for complex validations (e.g., `RESERVAR` validates student balance, schedule overlaps, and active booking limits before inserting the record).
- **Triggers:** Automated balance management (e.g., `RESTAR_SALDO` deducts a class upon booking, `SUMAR_SALDO` refunds the class if the cancellation is made with more than 48h notice).
- **Relational Integrity:** Strict separation between `clases_practicas` (availability) and `reservas` (transactions) to maintain accurate historical records.

<img src="imagenes/screenshots/sql_diagram.jpg" width="320">

---

## 🛠️ Technologies Used

| Layer | Technology |
|-------|-----------|
| Frontend | HTML5, CSS3, Vanilla JS, jQuery (AJAX) |
| Backend (API) | PHP 8 |
| Database | MySQL (AlwaysData) |
| Version Control| Git & GitHub |

---

## ⚙️ Local Setup

1. Clone the repository: `git clone https://github.com/jvmarcos-dev/GestDrive.git`
2. Set up a local server (XAMPP, WAMP, or Docker).
3. Import `db/gestdrive.sql` into your PHPMyAdmin.
4. Rename the `ficheros/conexion.example.php` file to `ficheros/conexion.php` and configure your credentials.
5. Open `localhost` in your browser.

**Test Credentials:**
- Administrator: `00000000a` / `1234`
- Student: `88990011R` / `1234`

---

## 👤 Author

**Juan Valentín Marcos Argandoña**

- LinkedIn: [Juan Valentín Marcos Argandoña](https://linkedin.com/in/juan-valentin-marcos-argandoña)
- GitHub: [@jvmarcos-dev](https://github.com/jvmarcos-dev)