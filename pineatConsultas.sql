/*Consulta 1: Obtener el número total de amigos que tiene una persona*/
SELECT COUNT(*) AS total_amigos
FROM es_amigo_de
WHERE persona1_id = 1 OR persona2_id = 1;

/*Consulta 2: Obtener el número total de publicaciones realizadas por cada persona*/
SELECT persona_id, COUNT(*) AS total_publicaciones
FROM publicaciones
GROUP BY persona_id;

/*Consulta 3: Listar los eventos que están programados para el futuro*/
SELECT *
FROM eventos
WHERE fecha_hora_inicio > NOW();

/*Consulta 4: Listar todas las publicaciones que contienen archivos multimedia*/
SELECT p.*
FROM publicaciones p
JOIN publicacion_Medias pm ON p.id = pm.publicacion_id;

/*Consulta 5: Listar todos los mensajes enviados por un usuario específico*/
SELECT m.*, c.persona1_id, c.persona2_id
FROM mensajes m
JOIN comunicaciones c ON m.comunicacion_id = c.id
WHERE c.persona1_id = 1 OR c.persona2_id = 1;

/*Consulta 6: Listar las publicaciones de tipo "Review" con calificaciones de 5 estrellas*/
SELECT p.*
FROM publicaciones p
JOIN reviews r ON p.id = r.publicacion_id
WHERE p.tipo = 'Review' AND r.estrellas = 5;

/*Consulta 7: Listar todas las personas que le dieron like a una publicación específica*/
SELECT p.*
FROM personas p
JOIN interactuan i ON p.id = i.persona_id
WHERE i.publicacion_id = 3 AND i.like = 1;

/*Consulta 8: Listar los comentarios más recientes en una publicación específica*/
SELECT *
FROM comentarios
WHERE publicacion_id = 2
ORDER BY created_at DESC;

/*Consulta 9: Listar todas las llamadas realizadas por un usuario específico*/
SELECT l.*, c.persona1_id, c.persona2_id
FROM llamadas l
JOIN comunicaciones c ON l.comunicacion_id = c.id
WHERE c.persona1_id = 1 OR c.persona2_id = 1;

/*Consulta 10: Listar todos los usuarios que han comentado en una publicación específica*/
SELECT DISTINCT pe.*
FROM personas pe
JOIN comentarios c ON pe.id = c.persona_id
WHERE c.publicacion_id = 3;

/*Consulta 11: Listar eventos que sucedieron en el mes de Septiembre*/
SELECT e.publicacion_id, p.contenido, e.fecha_hora_inicio, e.fecha_hora_fin
FROM eventos e
JOIN publicaciones p ON e.publicacion_id = p.id
WHERE e.fecha_hora_inicio BETWEEN '2024-09-01 00:00:00' AND '2024-09-30 23:59:59'
  AND e.deleted_at IS NULL;

/*Consulta 12: Listar las publicaciones con la mayor cantidad de likes*/
SELECT p.*, COUNT(i.persona_id) AS total_likes
FROM publicaciones p
LEFT JOIN interactuan i ON p.id = i.publicacion_id AND i.like = 1
GROUP BY p.id
ORDER BY total_likes DESC;

/*Consulta 13: Listar los comentarios de una publicación específica*/
SELECT p.nombre, p.apellido, c.contenido, c.created_at
FROM comentarios c
JOIN personas p ON c.persona_id = p.id
WHERE c.publicacion_id = 3
AND c.deleted_at IS NULL;

/*Consulta 14: Listar las publicaciones de una persona específica, ordenadas por la fecha de creación más reciente*/
SELECT *
FROM publicaciones
WHERE persona_id = 2
AND deleted_at IS NULL
ORDER BY created_at DESC;

/*Consulta 15: Listar las publicaciones con más comentarios*/
SELECT p.*, COUNT(c.id) AS total_comentarios
FROM publicaciones p
LEFT JOIN comentarios c ON p.id = c.publicacion_id
GROUP BY p.id
ORDER BY total_comentarios DESC;

/*Consulta 16: Obtener las notificaciones de una persona específica, ordenadas por tipo de notificación*/
SELECT n.*, t.tipo AS tipo_notificacion
FROM notificaciones n
JOIN tipo_de_notificaciones t ON n.tipo_id = t.id
WHERE n.persona_id = 3
ORDER BY t.tipo, n.created_at DESC;

/*Consulta 17: Listar todos los grupos a los que pertenece una persona específica y su rol en cada uno*/
SELECT g.nombre AS grupo, r.rol AS rol, pg.created_at AS fecha_union
FROM persona_grupos pg
JOIN grupos g ON pg.grupo_id = g.id
JOIN roles r ON pg.rol_id = r.id
WHERE pg.persona_id = 1
AND pg.deleted_at IS NULL;

/*Consulta 18: Ordenar las publicaciones desde la que tiene más likes a la que tiene menos*/
SELECT p.id, p.contenido, COUNT(i.publicacion_id) AS total_likes
FROM publicaciones p
LEFT JOIN interactuan i ON p.id = i.publicacion_id AND i.like = 1
WHERE p.deleted_at IS NULL
GROUP BY p.id, p.contenido
ORDER BY total_likes DESC;

/*Consulta 19: Listar las personas que son amigos de una persona específica*/
SELECT p.*
FROM personas p
JOIN es_amigo_de ead ON p.id = ead.persona2_id
WHERE ead.persona1_id = 1
UNION
SELECT p.*
FROM personas p
JOIN es_amigo_de ead ON p.id = ead.persona1_id
WHERE ead.persona2_id = 1;

/*Consulta 20: Listar las publicaciones de una persona en específico, ordenadas por la cantidad de likes y comentarios*/
SELECT p.*, 
       COALESCE(likes.total_likes, 0) AS total_likes, 
       COALESCE(coms.total_comentarios, 0) AS total_comentarios
FROM publicaciones p
LEFT JOIN (SELECT publicacion_id, COUNT(*) AS total_likes
           FROM interactuan
           WHERE `like` = 1
           GROUP BY publicacion_id) likes ON p.id = likes.publicacion_id
LEFT JOIN (SELECT publicacion_id, COUNT(*) AS total_comentarios
           FROM comentarios
           GROUP BY publicacion_id) coms ON p.id = coms.publicacion_id
WHERE p.persona_id = 2
ORDER BY total_likes DESC, total_comentarios DESC;

