# Contacts Manager – Ruby on Rails CRUD (MVC)

Aplicación web monolítica desarrollada con **Ruby on Rails** y **PostgreSQL** para la gestión de contactos. Implementa las operaciones principales de un CRUD siguiendo las convenciones de Rails y el patrón arquitectónico **Model-View-Controller (MVC)**.

## Características principales

- **Crear contactos:** registrar nuevos contactos.
- **Listar contactos:** consultar los contactos registrados.
- **Editar contactos:** actualizar la información existente.
- **Eliminar contactos:** eliminar registros con confirmación previa mediante Turbo.
- **Validaciones del modelo:** campos obligatorios, formato de correo electrónico y número telefónico de exactamente 8 dígitos.
- **Manejo de errores:** visualización de mensajes de validación y respuestas HTTP `422 Unprocessable Entity` cuando los datos no son válidos.
- **Notificaciones:** mensajes de confirmación mediante flash después de operaciones exitosas.
- **Formularios reutilizables:** uso de partials para evitar duplicación de código.

## Arquitectura y buenas prácticas

El proyecto utiliza la arquitectura MVC nativa de Ruby on Rails:

- **Models (`app/models/contact.rb`):** contienen las validaciones del modelo `Contact`, utilizando Active Record.
- **Controllers (`app/controllers/contacts_controller.rb`):** coordinan las solicitudes HTTP y las operaciones CRUD. Utilizan Strong Parameters para controlar los atributos permitidos.
- **Views (`app/views/contacts/`):** plantillas ERB para presentar la información y gestionar los formularios.
- **Partials:** `_form.html.erb` centraliza el formulario compartido entre las vistas de creación y edición.
- **Rutas RESTful (`config/routes.rb`):** utilizan `resources :contacts` para definir las rutas del recurso.
- **Migraciones (`db/migrate/`):** gestionan la estructura de PostgreSQL, incluyendo restricciones `NOT NULL` para los campos obligatorios y timestamps automáticos.

### Modelo Contact

| Campo | Tipo | Requerido | Validación |
|---|---|---|---|
| `name` | String | Sí | Presencia |
| `email` | String | Sí | Presencia y formato válido |
| `phone` | String | Sí | Presencia y exactamente 8 dígitos |
| `company` | String | No | Sin validación adicional |

La tabla también incluye `created_at` y `updated_at`, gestionados automáticamente por Active Record.

## Tecnologías y requisitos

- **Ruby:** 4.0.9
- **Ruby on Rails:** 8.1.4.1
- **PostgreSQL:** 16.10
- **ORM:** Active Record
- **Vistas:** ERB
- **Control de versiones:** Git

## Instalación y ejecución local

### 1. Clonar el repositorio

```bash
git clone https://github.com/josemaltez2511/contacts_manager.git
cd contacts_manager
```

### 2. Instalar dependencias

```bash
bundle install
```

### 3. Configurar la conexión a PostgreSQL

El proyecto utiliza la variable de entorno `POSTGRES_PASSWORD` para obtener la contraseña del usuario de PostgreSQL.

Configurá esta variable en tu entorno local antes de ejecutar los comandos de base de datos. No almacenes credenciales en el repositorio.

En PowerShell:

```powershell
$env:POSTGRES_PASSWORD = "TU_CONTRASEÑA"
```

### 4. Crear y preparar la base de datos

```bash
ruby bin/rails db:create
ruby bin/rails db:migrate
```

### 5. Iniciar el servidor

```bash
ruby bin/rails server
```

### 6. Acceder a la aplicación

Abrí el navegador en:

http://localhost:3000

## Pruebas automatizadas

El proyecto utiliza el framework de pruebas integrado de Rails.

Para ejecutar la suite completa:

```bash
ruby bin/rails test
```

**Resultado de verificación del proyecto:**

- 11 pruebas ejecutadas.
- 18 assertions.
- 0 failures.
- 0 errors.
- 0 skips.

## Autor

**José Abraham Maltez Barrantes**

GitHub: [@josemaltez2511](https://github.com/josemaltez2511)