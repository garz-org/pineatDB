/*Consulta 1: Listar las publicaciones por fecha de creación descendiente de una persona específica*/
SELECT * 
FROM publicaciones 
WHERE persona_id = 2
AND deleted_at IS NULL
ORDER BY created_at DESC;

/*Consulta 2: Listar los comentarios de una publicación específica*/
SELECT p.nombre, p.apellido, c.contenido, c.created_at
FROM comentarios c
JOIN personas p ON c.persona_id = p.id
WHERE c.publicacion_id = 2 AND c.deleted_at IS NULL;

/*Consulta 3: Listar eventos que sucedieron en el mes de Septiembre*/
SELECT e.publicacion_id, p.contenido, e.fecha_hora_inicio, e.fecha_hora_fin
FROM eventos e
JOIN publicaciones p ON e.publicacion_id = p.id
WHERE e.fecha_hora_inicio BETWEEN '2024-09-01 00:00:00' AND '2024-09-30 23:59:59'
  AND e.deleted_at IS NULL;
  
/*Consulta 4: Ordenar las publicaciones desde la que tiene más likes a la que tiene menos*/
SELECT p.id, p.contenido, COUNT(i.publicacion_id) AS total_likes
FROM publicaciones p
LEFT JOIN interactuan i ON p.id = i.publicacion_id AND i.like = 1
WHERE p.deleted_at IS NULL
GROUP BY p.id, p.contenido
ORDER BY total_likes DESC;

/*Consulta 5: Listar todos los grupos a los que pertenece una persona específica y su rol en cada uno*/
SELECT g.nombre AS grupo, r.rol AS rol, pg.created_at AS fecha_union
FROM persona_grupos pg
JOIN grupos g ON pg.grupo_id = g.id
JOIN roles r ON pg.rol_id = r.id
WHERE pg.persona_id = 1 AND pg.deleted_at IS NULL;

/*Consulta 6: Listar todos los usuarios que le dieron like a una pubicación específica*/
SELECT p.nombre, p.apellido, i.created_at AS fecha_like
FROM interactuan i
JOIN personas p ON i.persona_id = p.id
WHERE i.publicacion_id = 3
  AND i.like = 1 
  AND i.deleted_at IS NULL;

/*Consulta 7: Ordenar en órden descendiente las publicaciones de un usuario en específico 
	según su cantidad de likes y comentarios*/
SELECT p.id, p.contenido, 
       COALESCE(COUNT(DISTINCT i.publicacion_id), 0) AS total_likes,
       COALESCE(COUNT(DISTINCT c.id), 0) AS total_comentarios,
       (COALESCE(COUNT(DISTINCT i.publicacion_id), 0) + COALESCE(COUNT(DISTINCT c.id), 0)) AS total_interacciones
FROM publicaciones p
LEFT JOIN interactuan i ON p.id = i.publicacion_id AND i.like = 1 AND i.deleted_at IS NULL
LEFT JOIN comentarios c ON p.id = c.publicacion_id AND c.deleted_at IS NULL
WHERE p.persona_id = 2
  AND p.deleted_at IS NULL
GROUP BY p.id, p.contenido
ORDER BY total_interacciones DESC;

/*Consulta 8: Listar todas las notificaciones de una persona, ordenadas por fecha*/
SELECT n.*, t.tipo 
FROM notificaciones n
JOIN tipo_de_notificaciones t ON n.tipo_id = t.id
WHERE n.persona_id = 3
AND n.deleted_at IS NULL
ORDER BY n.created_at DESC;

/*Consulta 9: Listar reviews de 5 estrellas*/
SELECT p.id, p.contenido, r.estrellas
FROM publicaciones p
JOIN reviews r ON p.id = r.publicacion_id
WHERE r.estrellas = 5
AND p.deleted_at IS NULL;

/*Consulta 10: Listar los amigos de una persona específica*/
SELECT p.id, p.nombre, p.apellido
FROM personas p
JOIN es_amigo_de e ON p.id = e.persona2_id
WHERE e.persona1_id = 1
AND e.deleted_at IS NULL;

