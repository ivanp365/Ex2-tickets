# 🎫 Tickets Frontend — Examen Parcial React

Aplicación frontend en **React** que consume el backend `tickets-backend` (Spring Boot + JWT).

---

## 📁 Estructura del proyecto

```
tickets-frontend/
├── public/
│   └── index.html               # HTML base
├── src/
│   ├── context/
│   │   └── AuthContext.jsx      # Estado global de autenticación
│   ├── components/
│   │   └── PrivateRoute.jsx     # Protección de rutas privadas
│   ├── services/
│   │   ├── api.js               # Axios con interceptores JWT
│   │   ├── authService.js       # Servicio de login/logout
│   │   └── ticketService.js     # Servicio de tickets y categorías
│   ├── pages/
│   │   ├── Login.jsx            # Punto 1: Pantalla de login
│   │   ├── TicketList.jsx       # Punto 2: Listado con filtros
│   │   └── CreateTicket.jsx     # Punto 3: Formulario crear ticket
│   ├── App.jsx                  # Rutas de la aplicación
│   └── index.js                 # Punto de entrada
├── package.json
└── .gitignore
```

---

## ▶️ Cómo correr el proyecto

```bash
# 1. Instalar dependencias
npm install

# 2. Iniciar la app (requiere que el backend esté corriendo en puerto 8080)
npm start
```

La app abre en `http://localhost:3000`

---

## 📌 Punto 1 — Login con JWT y protección de rutas

**Archivo:** `src/pages/Login.jsx`, `src/context/AuthContext.jsx`, `src/components/PrivateRoute.jsx`, `src/services/api.js`

### ¿Qué hace?
- La pantalla de Login tiene un formulario con campos `username` y `password`.
- Al enviar el formulario, llama al endpoint **`POST /api/auth/login`** del backend.
- El backend responde con un objeto `{ token, id, username, email, roles }`.
- El **token JWT** se guarda en `localStorage` con la clave `token`.
- Los datos del usuario se guardan en `localStorage` con la clave `user`.
- Si el login falla (credenciales incorrectas), muestra un mensaje de error en rojo.
- Una vez autenticado, redirige automáticamente a `/tickets`.

### Protección de rutas:
- El componente `PrivateRoute` envuelve las rutas privadas (`/tickets`, `/tickets/new`).
- Si el usuario intenta acceder a esas rutas **sin estar autenticado**, es redirigido a `/login`.
- Funciona leyendo si existe un token en `localStorage`.

### Interceptor de Axios (`src/services/api.js`):
- Cada petición HTTP **agrega automáticamente** el header `Authorization: Bearer <token>`.
- Si el servidor responde con **401 (No autorizado)**, limpia el `localStorage` y redirige al login.

---

## 📌 Punto 2 — Listado de tickets con filtros

**Archivo:** `src/pages/TicketList.jsx`

### ¿Qué hace?
- Al cargar la página, hace una petición **`GET /api/tickets`** para obtener todos los tickets.
- Muestra los datos en una tabla con las columnas: **#, Título, Estado, Prioridad, Categoría, Asignado a, Fecha**.
- Tiene **3 filtros combinados**:
  1. **Búsqueda por texto**: filtra por título o descripción en tiempo real.
  2. **Filtro por estado**: `OPEN | IN_PROGRESS | RESOLVED | CLOSED`.
  3. **Filtro por prioridad**: `LOW | MEDIUM | HIGH | CRITICAL`.
- Los estados y prioridades se muestran como **badges de colores** para mejor visualización.
- Tiene un botón "Actualizar" para recargar los tickets desde el servidor.
- Muestra un contador "Mostrando X de Y tickets".
- Tiene botón "Cerrar Sesión" que limpia el token y redirige al login.
- Botón "+ Nuevo Ticket" que lleva al formulario de creación.

---

## 📌 Punto 3 — Formulario para crear ticket

**Archivo:** `src/pages/CreateTicket.jsx`

### ¿Qué hace?
- Formulario con los campos requeridos por el backend:
  - **Título** (texto, mínimo 5 caracteres, máximo 100)
  - **Descripción** (textarea, mínimo 10 caracteres, máximo 500)
  - **Prioridad** (select: Baja / Media / Alta / Crítica)
  - **Categoría** (select que carga desde **`GET /api/categories`**)
- Al enviar hace **`POST /api/tickets`** con el body:
  ```json
  {
    "title": "...",
    "description": "...",
    "priority": "MEDIUM",
    "categoryId": 1
  }
  ```
- Tiene **validación en el frontend** antes de enviar: campos vacíos, longitudes mínimas.
- Muestra errores específicos por campo (en rojo debajo del input).
- Muestra un contador de caracteres en cada campo de texto.
- Al crear exitosamente muestra un mensaje de éxito y redirige a la lista en 1.5 segundos.
- Si el backend responde con error, lo muestra en pantalla.

---

## 🔌 Endpoints del backend consumidos

| Método | Endpoint               | Descripción                    |
|--------|------------------------|--------------------------------|
| POST   | `/api/auth/login`      | Autenticación, retorna JWT     |
| GET    | `/api/tickets`         | Obtener todos los tickets      |
| POST   | `/api/tickets`         | Crear un nuevo ticket          |
| GET    | `/api/categories`      | Obtener categorías disponibles |

---

## 🔐 Credenciales de prueba

El backend inicializa datos por defecto (según `DataInitializer.java`):

| Usuario   | Contraseña | Rol   |
|-----------|------------|-------|
| `admin`   | `admin123` | ADMIN |
| `user`    | `user123`  | USER  |

---

## 🛠️ Tecnologías usadas

- **React 18** — librería de UI
- **React Router DOM v6** — manejo de rutas
- **Axios** — cliente HTTP con interceptores
- **Context API** — estado global de autenticación
- **localStorage** — persistencia del token JWT
