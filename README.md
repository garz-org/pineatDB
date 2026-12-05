# PinEat · Base de datos

Scripts SQL de la base de datos **`pineatDB`** de **PinEat**, una red social gastronómica. Todos los servicios del sistema comparten esta base.

Motor: **MySQL / MariaDB** (InnoDB, utf8mb4).

## Archivos

| Archivo | Contenido |
|---|---|
| `pineatDDL.sql` | Creación de tablas, claves primarias y foráneas |
| `pineatDML.sql` | Datos de prueba |
| `pineatConsultas.sql` | Consultas de ejemplo |
| `pineatPermisos.sql` | Usuarios de la base y sus permisos |
| `pineatdb.sql` | Dump completo de la base |

## Modelo de datos

- **Usuarios y perfiles:** `users`, `personas`, `admin_users`
- **Contenido:** `publicaciones` (tipo Receta, Review o Evento), `publicacion_Medias` (imágenes y videos), `eventos` (fecha de inicio y fin), `reviews` (de 1 a 5 estrellas y ubicación)
- **Interacción:** `comentarios` (admite respuestas a otros comentarios), `interactuan` (likes, uno por persona y publicación)
- **Grupos:** `grupos`, `roles`, `persona_grupos`
- **Social:** `es_amigo_de`, `comunicaciones`, `mensajes`, `llamadas` (llamada o videollamada), `estados`
- **Notificaciones:** `notificaciones`, `tipo_de_notificaciones`
- Borrado lógico (`deleted_at`) en las tablas principales

## Roles de acceso

| Usuario | Permisos |
|---|---|
| `pineat` | Todos los permisos sobre `pineatDB` (lo usan las aplicaciones) |
| `moderador` | Gestiona publicaciones y comentarios; puede leer personas |
| `miembro` | Lee publicaciones y personas; crea y edita publicaciones y comentarios |
| `visitante` | Solo puede leer publicaciones |

## Uso

```bash
mysql -u root -p < pineatdb.sql
```

O, por partes:

```bash
mysql -u root -p < pineatDDL.sql
mysql -u root -p pineatDB < pineatDML.sql
mysql -u root -p < pineatPermisos.sql
```

## Proyecto PinEat

[frontend](https://github.com/garz-org/diseno-web) · [api-usuarios](https://github.com/garz-org/api-usuarios) · [api-posts](https://github.com/garz-org/api-posts) · [api-grupos](https://github.com/garz-org/api-grupos) · [backoffice](https://github.com/garz-org/backoffice) · [docker](https://github.com/garz-org/docker) · [ansible](https://github.com/garz-org/ansible)

## Autores

Proyecto del grupo **GARZ**, 3.º BH de la Escuela Superior de Informática (ESI, UTU), Uruguay, 2024.

| Integrante | Rol | Trabajo principal |
|---|---|---|
| **Anna Mourelle** | Coordinadora (líder) | Infraestructura (Ansible, Docker), APIs, backoffice, frontend y base de datos |
| **Zoé Cardoso** | Sub-coordinadora | Frontend, organización del [tablero del proyecto](https://github.com/orgs/garz-org/projects/1/views/1) y plan de empresa (Formación Empresarial) |
| **Gonzalo Gaite** | Miembro | Base de datos y documentación de Análisis y Diseño de Aplicaciones |
