/*
Administrador (root o pineat):
Acceso completo (lectura, escritura, modificación y eliminación) a todas las tablas y columnas.

Moderador:
Acceso de lectura a todas las tablas.
Acceso de escritura/modificación solo a las tablas de publicaciones, comentarios e interacciones.

Miembro:
Acceso de lectura a las tablas personas, publicaciones, y comentarios.
Acceso de escritura/modificación limitado a sus propias publicaciones, comentarios e interacciones.

Usuario no autenticado (Visitante):
Acceso de lectura solo a las tablas públicas (como publicaciones y comentarios que estén marcados como públicos).
*/

GRANT ALL PRIVILEGES ON pineatDB.* TO 'root'@'localhost';
GRANT ALL PRIVILEGES ON pineatDB.* TO 'pineat'@'localhost';

GRANT SELECT, INSERT, UPDATE, DELETE ON pineatDB.publicaciones TO 'moderador'@'localhost';
GRANT SELECT, INSERT, UPDATE, DELETE ON pineatDB.comentarios TO 'moderador'@'localhost';
GRANT SELECT ON pineatDB.personas TO 'moderador'@'localhost';

GRANT SELECT ON pineatDB.publicaciones TO 'miembro'@'localhost';
GRANT SELECT ON pineatDB.personas TO 'miembro'@'localhost';
GRANT INSERT, UPDATE ON pineatDB.publicaciones TO 'miembro'@'localhost';
GRANT INSERT, UPDATE ON pineatDB.comentarios TO 'miembro'@'localhost';

GRANT SELECT ON pineatDB.publicaciones TO 'visitante'@'localhost';

FLUSH PRIVILEGES;
