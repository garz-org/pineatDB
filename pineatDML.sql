INSERT INTO `users` (`name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`)
VALUES
('Anna Doe', 'anna@example.com', NOW(), 'hashedpassword1', 'token123', NOW(), NOW()),
('John Smith', 'john@example.com', NULL, 'hashedpassword2', NULL, NOW(), NOW()),
('Maria Garcia', 'maria@example.com', NOW(), 'hashedpassword3', 'token456', NOW(), NOW()),
('Carlos Lopez', 'carlos@example.com', NULL, 'hashedpassword4', 'token789', NOW(), NOW()),
('Lucia Gomez', 'lucia@example.com', NOW(), 'hashedpassword5', NULL, NOW(), NOW()),
('Pedro Fernandez', 'pedro@example.com', NOW(), 'hashedpassword6', 'tokenABC', NOW(), NOW()),
('Laura Martinez', 'laura@example.com', NULL, 'hashedpassword7', 'tokenDEF', NOW(), NOW()),
('Jose Perez', 'jose@example.com', NOW(), 'hashedpassword8', NULL, NOW(), NOW()),
('Daniela Ruiz', 'daniela@example.com', NOW(), 'hashedpassword9', 'tokenGHI', NOW(), NOW()),
('Esteban Morales', 'esteban@example.com', NULL, 'hashedpassword10', 'tokenJKL', NOW(), NOW());

INSERT INTO `personas` (`user_id`, `nombre`, `apellido`, `biografia`, `foto`, `publico`, `created_at`, `updated_at`, `deleted_at`)
VALUES
(1, 'Anna', 'Doe', 'Desarrolladora apasionada por la tecnología', NULL, 1, NOW(), NOW(), NULL),
(2, 'John', 'Smith', 'Especialista en bases de datos y optimización', NULL, 1, NOW(), NOW(), NULL),
(3, 'Maria', 'Garcia', 'Diseñadora gráfica con más de 10 años de experiencia', NULL, 0, NOW(), NOW(), NULL),
(4, 'Carlos', 'Lopez', 'Ingeniero de software especializado en backend', NULL, 1, NOW(), NOW(), NULL),
(5, 'Lucia', 'Gomez', 'Investigadora en inteligencia artificial y machine learning', NULL, 0, NOW(), NOW(), NULL),
(6, 'Pedro', 'Fernandez', 'Experto en ciberseguridad y auditoría de sistemas', NULL, 1, NOW(), NOW(), NULL),
(7, 'Laura', 'Martinez', 'Frontend developer, apasionada por las interfaces de usuario', NULL, 1, NOW(), NOW(), NULL),
(8, 'Jose', 'Perez', 'Administrador de sistemas con amplia experiencia en Linux', NULL, 0, NOW(), NOW(), NULL),
(9, 'Daniela', 'Ruiz', 'Consultora de negocios tecnológicos', NULL, 1, NOW(), NOW(), NULL),
(10, 'Esteban', 'Morales', 'Desarrollador móvil especializado en iOS y Android', NULL, 1, NOW(), NOW(), NULL);

INSERT INTO `publicaciones` (`persona_id`, `contenido`, `url`, `tipo`, `created_at`, `updated_at`, `deleted_at`)
VALUES
(1, 'Receta fácil de guacamole, perfecta para acompañar nachos o tacos.', 'https://example.com/receta-guacamole', 'Receta', NOW(), NOW(), NULL),
(2, 'Review del restaurante “El Buen Sabor”, la mejor comida casera en la ciudad.', 'https://example.com/review-el-buen-sabor', 'Review', NOW(), NOW(), NULL),
(3, 'Evento de comida callejera en el centro, con las mejores food trucks de la región.', 'https://example.com/evento-food-trucks', 'Evento', NOW(), NOW(), NULL),
(4, 'Receta de ensalada César clásica, fresca y deliciosa.', 'https://example.com/receta-ensalada-cesar', 'Receta', NOW(), NOW(), NULL),
(5, 'Mi experiencia en el restaurante “La Parrilla Argentina”, el mejor asado que he probado.', 'https://example.com/review-la-parrilla-argentina', 'Review', NOW(), NOW(), NULL),
(6, 'Evento de maridaje de vinos y quesos, una experiencia gourmet.', 'https://example.com/evento-maridaje-vinos', 'Evento', NOW(), NOW(), NULL),
(7, 'Receta de brownies caseros, muy fáciles y rápidos de hacer.', 'https://example.com/receta-brownies', 'Receta', NOW(), NOW(), NULL),
(8, 'El restaurante “Sabor de Oriente” ofrece los mejores platos de la cocina asiática.', 'https://example.com/review-sabor-de-oriente', 'Review', NOW(), NOW(), NULL),
(9, 'Evento de cocina italiana en el parque central, aprende a hacer pasta fresca.', 'https://example.com/evento-cocina-italiana', 'Evento', NOW(), NOW(), NULL),
(10, 'Receta de hamburguesa vegana, con ingredientes naturales y sabrosos.', 'https://example.com/receta-hamburguesa-vegana', 'Receta', NOW(), NOW(), NULL),
(1, 'Mi visita al restaurante “Los Tacos de Oro”, un lugar excelente para comer tacos.', 'https://example.com/review-tacos-de-oro', 'Review', NOW(), NOW(), NULL),
(2, 'Evento de degustación de postres, ¡ven y disfruta las mejores dulzuras!', 'https://example.com/evento-degustacion-postres', 'Evento', NOW(), NOW(), NULL),
(3, 'Receta de pasta carbonara auténtica, simple y deliciosa.', 'https://example.com/receta-pasta-carbonara', 'Receta', NOW(), NOW(), NULL),
(4, 'Review del restaurante “La Cava”, un lugar perfecto para los amantes del vino.', 'https://example.com/review-la-cava', 'Review', NOW(), NOW(), NULL),
(5, 'Evento de cocina fusión: combina sabores asiáticos y latinoamericanos.', 'https://example.com/evento-cocina-fusion', 'Evento', NOW(), NOW(), NULL),
(6, 'Receta de pollo al curry con arroz basmati, ideal para una cena exótica.', 'https://example.com/receta-pollo-curry', 'Receta', NOW(), NOW(), NULL),
(7, 'Mi opinión sobre el restaurante “Los Sabores del Mar”, el mejor lugar para comer mariscos.', 'https://example.com/review-sabores-del-mar', 'Review', NOW(), NOW(), NULL),
(8, 'Evento de brunch dominical, con las mejores opciones para disfrutar en familia.', 'https://example.com/evento-brunch', 'Evento', NOW(), NOW(), NULL),
(9, 'Receta de cheesecake clásico, ideal para cualquier ocasión.', 'https://example.com/receta-cheesecake', 'Receta', NOW(), NOW(), NULL),
(10, 'Review del restaurante “Fuego y Sal”, un lugar imperdible para los amantes de la carne.', 'https://example.com/review-fuego-y-sal', 'Review', NOW(), NOW(), NULL);

INSERT INTO `comentarios` (`publicacion_id`, `persona_id`, `comentario_id`, `contenido`, `created_at`, `updated_at`, `deleted_at`)
VALUES
(1, 2, NULL, '¡Esta receta de guacamole se ve increíble! ¿Podrías compartir los ingredientes?', NOW(), NOW(), NULL),
(1, 1, NULL, 'Claro, los ingredientes son aguacate, cebolla, cilantro, limón, y sal.', NOW(), NOW(), NULL),
(2, 3, NULL, 'Coincido, “El Buen Sabor” tiene comida casera deliciosa. ¿Qué plato recomiendas?', NOW(), NOW(), NULL),
(2, 2, 3, 'Definitivamente, el pastel de carne es imperdible.', NOW(), NOW(), NULL),
(3, 4, NULL, '¡Qué emocionante! ¿Habrá alguna especialidad en el evento de comida callejera?', NOW(), NOW(), NULL),
(3, 5, 4, 'Sí, habrá tacos de diferentes regiones y también comida asiática.', NOW(), NOW(), NULL),
(4, 6, NULL, 'La ensalada César es mi favorita. ¿Tienes alguna recomendación para aderezo?', NOW(), NOW(), NULL),
(4, 1, 6, 'Sí, te recomiendo usar aderezo César casero con ajo y parmesano.', NOW(), NOW(), NULL),
(5, 7, NULL, '¡Estoy deseando probar el asado! ¿Cuál es tu corte de carne favorito en “La Parrilla Argentina”?', NOW(), NOW(), NULL),
(5, 2, 7, 'El bife de chorizo es excelente, muy tierno y sabroso.', NOW(), NOW(), NULL),
(6, 8, NULL, '¿Dónde se llevará a cabo el evento de maridaje de vinos? ¿Se necesita reserva?', NOW(), NOW(), NULL),
(6, 3, 8, 'El evento será en el Hotel Gourmet y sí, se recomienda hacer una reserva anticipada.', NOW(), NOW(), NULL),
(7, 9, NULL, 'Estos brownies se ven deliciosos. ¿Cuánto tiempo de horneado recomiendas?', NOW(), NOW(), NULL),
(7, 4, 9, 'Recomiendo hornearlos durante 20-25 minutos a 180°C.', NOW(), NOW(), NULL),
(8, 10, NULL, 'El sushi en “Sabor de Oriente” es excelente. ¿Qué plato específico recomendarías?', NOW(), NOW(), NULL),
(8, 5, 10, 'El sushi de atún y el tempura son mis favoritos.', NOW(), NOW(), NULL),
(9, 6, NULL, '¿Qué tipo de pasta se enseñará en el evento de cocina italiana?', NOW(), NOW(), NULL),
(9, 7, 6, 'Se enseñará a hacer pasta fresca, incluyendo raviolis y tagliatelle.', NOW(), NOW(), NULL),
(10, 8, NULL, 'La hamburguesa vegana suena fantástica. ¿Podrías recomendar algún acompañamiento?', NOW(), NOW(), NULL),
(10, 9, 8, 'Un acompañamiento excelente sería una ensalada de col o papas al horno.', NOW(), NOW(), NULL),
(11, 1, NULL, '¡Me encantó la receta de brownies! ¿Tienes alguna sugerencia para variaciones?', NOW(), NOW(), NULL),
(11, 2, 1, 'Puedes añadir nueces o chispas de chocolate para darle un toque extra.', NOW(), NOW(), NULL),
(12, 3, NULL, 'El cheesecake se ve perfecto. ¿Tienes algún consejo para evitar que se queme?', NOW(), NOW(), NULL),
(12, 4, 3, 'Asegúrate de usar un baño María y no sobrecalentar el horno.', NOW(), NOW(), NULL),
(13, 5, NULL, 'La lasaña se ve increíble. ¿Cómo logras que las capas sean uniformes?', NOW(), NOW(), NULL),
(13, 6, 5, 'Usa una espátula para alisar cada capa y asegúrate de que la mezcla de queso esté bien distribuida.', NOW(), NOW(), NULL);

INSERT INTO `interactuan` (`persona_id`, `publicacion_id`, `like`, `created_at`, `updated_at`, `deleted_at`)
VALUES
(1, 1, 1, NOW(), NOW(), NULL),
(2, 1, 1, NOW(), NOW(), NULL),
(3, 2, 1, NOW(), NOW(), NULL),
(4, 2, 0, NOW(), NOW(), NULL),
(5, 3, 1, NOW(), NOW(), NULL),
(6, 3, 1, NOW(), NOW(), NULL),
(7, 4, 1, NOW(), NOW(), NULL),
(8, 4, 0, NOW(), NOW(), NULL),
(9, 5, 1, NOW(), NOW(), NULL),
(10, 5, 1, NOW(), NOW(), NULL),
(1, 6, 1, NOW(), NOW(), NULL),
(2, 6, 0, NOW(), NOW(), NULL),
(3, 7, 1, NOW(), NOW(), NULL),
(4, 7, 1, NOW(), NOW(), NULL),
(5, 8, 0, NOW(), NOW(), NULL),
(6, 8, 1, NOW(), NOW(), NULL),
(7, 9, 1, NOW(), NOW(), NULL),
(8, 9, 1, NOW(), NOW(), NULL),
(9, 10, 0, NOW(), NOW(), NULL),
(10, 10, 1, NOW(), NOW(), NULL);

INSERT INTO `grupos` (`nombre`, `biografia`, `foto`, `created_at`, `updated_at`, `deleted_at`)
VALUES
('Amantes del Chocolate', 'Un grupo para todos los que disfrutan del chocolate en todas sus formas.', NULL, NOW(), NOW(), NULL),
('Cocina Vegana', 'Recetas y consejos para una alimentación basada en plantas.', NULL, NOW(), NOW(), NULL),
('Foodies del Mundo', 'Explora las delicias culinarias de diferentes culturas y países.', NULL, NOW(), NOW(), NULL),
('Eventos Gastronómicos', 'Entérate de los mejores eventos de comida en tu ciudad.', NULL, NOW(), NOW(), NULL),
('Recetas Rápidas', 'Recetas sencillas y rápidas para aquellos con poco tiempo.', NULL, NOW(), NOW(), NULL),
('Café y Pastelería', 'Todo sobre café y deliciosas opciones de pastelería.', NULL, NOW(), NOW(), NULL),
('Cocina Internacional', 'Descubre y comparte recetas de todo el mundo.', NULL, NOW(), NOW(), NULL),
('Maridaje de Vinos y Comida', 'Tips y recetas para combinar vinos con la comida.', NULL, NOW(), NOW(), NULL),
('Amigos del Asado', 'Para los entusiastas de la parrilla y los asados.', NULL, NOW(), NOW(), NULL),
('Gastronomía Molecular', 'Experimenta con técnicas y recetas de la cocina molecular.', NULL, NOW(), NOW(), NULL);

INSERT INTO `roles` (`rol`, `created_at`, `updated_at`, `deleted_at`)
VALUES
('Administrador', NOW(), NOW(), NULL),
('Moderador', NOW(), NOW(), NULL),
('Miembro', NOW(), NOW(), NULL);

INSERT INTO `persona_grupos` (`persona_id`, `grupo_id`, `rol_id`, `created_at`, `updated_at`, `deleted_at`)
VALUES
(1, 1, 3, NOW(), NOW(), NULL), -- Persona 1 en el grupo "Amantes del Chocolate" como Miembro
(2, 1, 1, NOW(), NOW(), NULL), -- Persona 2 en el grupo "Amantes del Chocolate" como Administrador
(3, 2, 2, NOW(), NOW(), NULL), -- Persona 3 en el grupo "Cocina Vegana" como Moderador
(4, 2, 3, NOW(), NOW(), NULL), -- Persona 4 en el grupo "Cocina Vegana" como Miembro
(5, 3, 3, NOW(), NOW(), NULL), -- Persona 5 en el grupo "Foodies del Mundo" como Miembro
(6, 3, 2, NOW(), NOW(), NULL), -- Persona 6 en el grupo "Foodies del Mundo" como Moderador
(7, 4, 1, NOW(), NOW(), NULL), -- Persona 7 en el grupo "Eventos Gastronómicos" como Administrador
(8, 4, 3, NOW(), NOW(), NULL), -- Persona 8 en el grupo "Eventos Gastronómicos" como Miembro
(9, 5, 2, NOW(), NOW(), NULL), -- Persona 9 en el grupo "Recetas Rápidas" como Moderador
(10, 5, 3, NOW(), NOW(), NULL); -- Persona 10 en el grupo "Recetas Rápidas" como Miembro

INSERT INTO `publicacion_Medias` (`media`, `publicacion_id`, `created_at`, `updated_at`, `deleted_at`)
VALUES
-- Archivos adjuntos para la publicación 1
('https://example.com/images/guacamole.jpg', 1, NOW(), NOW(), NULL),
('https://example.com/images/guacamole_recipe.jpg', 1, NOW(), NOW(), NULL),

-- Archivos adjuntos para la publicación 2
('https://example.com/images/restaurant_review.jpg', 2, NOW(), NOW(), NULL),

-- Archivos adjuntos para la publicación 3
('https://example.com/images/street_food_event.jpg', 3, NOW(), NOW(), NULL),
('https://example.com/images/street_food_vendor.jpg', 3, NOW(), NOW(), NULL),

-- Archivos adjuntos para la publicación 4
('https://example.com/images/cesar_salad.jpg', 4, NOW(), NOW(), NULL),

-- Archivos adjuntos para la publicación 5
('https://example.com/images/argentinian_parrilla.jpg', 5, NOW(), NOW(), NULL),

-- Archivos adjuntos para la publicación 6
('https://example.com/images/wine_pairing.jpg', 6, NOW(), NOW(), NULL),
('https://example.com/images/wine_selection.jpg', 6, NOW(), NOW(), NULL),

-- Archivos adjuntos para la publicación 7
('https://example.com/images/brownies.jpg', 7, NOW(), NOW(), NULL),

-- Archivos adjuntos para la publicación 8
('https://example.com/images/asian_sushi.jpg', 8, NOW(), NOW(), NULL),

-- Archivos adjuntos para la publicación 9
('https://example.com/images/italian_pasta.jpg', 9, NOW(), NOW(), NULL),

-- Archivos adjuntos para la publicación 10
('https://example.com/images/vegan_burger.jpg', 10, NOW(), NOW(), NULL);

INSERT INTO `eventos` (`publicacion_id`, `fecha_hora_inicio`, `fecha_hora_fin`, `created_at`, `updated_at`, `deleted_at`)
VALUES
(3, '2024-09-15 10:00:00', '2024-09-15 14:00:00', NOW(), NOW(), NULL), -- Evento de comida callejera
(7, '2024-09-20 18:00:00', '2024-09-20 22:00:00', NOW(), NOW(), NULL); -- Evento de pastelería

INSERT INTO `reviews` (`publicacion_id`, `estrellas`, `ubicacion`, `created_at`, `updated_at`, `deleted_at`)
VALUES
(2, 4, 'Restaurante El Gourmet, Ciudad de México', NOW(), NOW(), NULL), -- Reseña de restaurante
(5, 5, 'Asador La Parrilla, Buenos Aires', NOW(), NOW(), NULL), -- Reseña de asado
(8, 3, 'Sushi House, Tokio', NOW(), NOW(), NULL), -- Reseña de sushi
(10, 4, 'Vegan Delights, Los Ángeles', NOW(), NOW(), NULL); -- Reseña de hamburguesa vegana

INSERT INTO `es_amigo_de` (`persona1_id`, `persona2_id`, `created_at`, `updated_at`, `deleted_at`)
VALUES
(1, 2, NOW(), NOW(), NULL), -- Persona 1 y Persona 2 son amigos
(1, 3, NOW(), NOW(), NULL), -- Persona 1 y Persona 3 son amigos
(2, 4, NOW(), NOW(), NULL), -- Persona 2 y Persona 4 son amigos
(3, 4, NOW(), NOW(), NULL), -- Persona 3 y Persona 4 son amigos
(4, 5, NOW(), NOW(), NULL), -- Persona 4 y Persona 5 son amigos
(5, 6, NOW(), NOW(), NULL), -- Persona 5 y Persona 6 son amigos
(6, 7, NOW(), NOW(), NULL), -- Persona 6 y Persona 7 son amigos
(7, 8, NOW(), NOW(), NULL), -- Persona 7 y Persona 8 son amigos
(8, 9, NOW(), NOW(), NULL), -- Persona 8 y Persona 9 son amigos
(4, 1, NOW(), NOW(), NULL), -- Persona 4 y Persona 1 son amigos
(9, 10, NOW(), NOW(), NULL); -- Persona 9 y Persona 10 son amigos

INSERT INTO `estados` (`estado`, `created_at`, `updated_at`, `deleted_at`)
VALUES
('Visto', NOW(), NOW(), NULL),     -- Estado: Visto
('Enviado', NOW(), NOW(), NULL),   -- Estado: Enviado
('Pendiente', NOW(), NOW(), NULL); -- Estado: Pendiente

INSERT INTO `comunicaciones` (`id`, `persona1_id`, `persona2_id`, `created_at`, `updated_at`, `deleted_at`)
VALUES
(1, 1, 2, NOW(), NOW(), NULL), -- Comunicación entre Persona 1 y Persona 2
(2, 1, 3, NOW(), NOW(), NULL), -- Comunicación entre Persona 1 y Persona 3
(3, 2, 4, NOW(), NOW(), NULL), -- Comunicación entre Persona 2 y Persona 4
(4, 3, 4, NOW(), NOW(), NULL), -- Comunicación entre Persona 3 y Persona 4
(5, 4, 5, NOW(), NOW(), NULL), -- Comunicación entre Persona 4 y Persona 5
(6, 5, 6, NOW(), NOW(), NULL), -- Comunicación entre Persona 5 y Persona 6
(7, 6, 7, NOW(), NOW(), NULL), -- Comunicación entre Persona 6 y Persona 7
(8, 7, 8, NOW(), NOW(), NULL), -- Comunicación entre Persona 7 y Persona 8
(9, 8, 9, NOW(), NOW(), NULL), -- Comunicación entre Persona 8 y Persona 9
(10, 9, 10, NOW(), NOW(), NULL), -- Comunicación entre Persona 9 y Persona 10
(11, 4, 1, NOW(), NOW(), NULL); -- Comunicación entre Persona 4 y Persona 1

INSERT INTO `mensajes` (`comunicacion_id`, `persona1_id`, `persona2_id`, `estado_id`, `contenido`, `created_at`, `updated_at`, `deleted_at`)
VALUES
(1, 1, 2, 1, 'Hola, ¿cómo estás?', NOW(), NOW(), NULL), -- Mensaje visto en la comunicación 1 entre Persona 1 y Persona 2
(2, 2, 3, 2, 'Recibí tu mensaje, gracias.', NOW(), NOW(), NULL), -- Mensaje enviado en la comunicación 2 entre Persona 2 y Persona 3
(3, 3, 4, 3, '¿Podemos hablar más tarde?', NOW(), NOW(), NULL), -- Mensaje pendiente en la comunicación 3 entre Persona 3 y Persona 4
(4, 4, 1, 1, '¡Hola de nuevo!', NOW(), NOW(), NULL), -- Mensaje visto en la comunicación 4 entre Persona 4 y Persona 1
(5, 1, 3, 2, 'Nos vemos mañana.', NOW(), NOW(), NULL); -- Mensaje enviado en la comunicación 5 entre Persona 1 y Persona 3

INSERT INTO `llamadas` (`comunicacion_id`, `persona1_id`, `persona2_id`, `llamada`, `fecha_hora_inicio`, `fecha_hora_fin`, `created_at`, `updated_at`, `deleted_at`)
VALUES
(1, 1, 2, 'Videollamada', NOW(), DATE_ADD(NOW(), INTERVAL 30 MINUTE), NOW(), NOW(), NULL), -- Videollamada entre Persona 1 y Persona 2
(2, 1, 3, 'Llamada', NOW(), DATE_ADD(NOW(), INTERVAL 15 MINUTE), NOW(), NOW(), NULL), -- Llamada entre Persona 1 y Persona 3
(3, 2, 4, 'Videollamada', NOW(), DATE_ADD(NOW(), INTERVAL 45 MINUTE), NOW(), NOW(), NULL), -- Videollamada entre Persona 2 y Persona 4
(4, 3, 4, 'Llamada', NOW(), DATE_ADD(NOW(), INTERVAL 10 MINUTE), NOW(), NOW(), NULL), -- Llamada entre Persona 3 y Persona 4
(5, 4, 5, 'Videollamada', NOW(), DATE_ADD(NOW(), INTERVAL 60 MINUTE), NOW(), NOW(), NULL), -- Videollamada entre Persona 4 y Persona 5
(6, 5, 6, 'Llamada', NOW(), DATE_ADD(NOW(), INTERVAL 20 MINUTE), NOW(), NOW(), NULL), -- Llamada entre Persona 5 y Persona 6
(7, 6, 7, 'Videollamada', NOW(), DATE_ADD(NOW(), INTERVAL 35 MINUTE), NOW(), NOW(), NULL), -- Videollamada entre Persona 6 y Persona 7
(8, 7, 8, 'Llamada', NOW(), DATE_ADD(NOW(), INTERVAL 12 MINUTE), NOW(), NOW(), NULL), -- Llamada entre Persona 7 y Persona 8
(9, 8, 9, 'Videollamada', NOW(), DATE_ADD(NOW(), INTERVAL 50 MINUTE), NOW(), NOW(), NULL), -- Videollamada entre Persona 8 y Persona 9
(10, 9, 10, 'Llamada', NOW(), DATE_ADD(NOW(), INTERVAL 25 MINUTE), NOW(), NOW(), NULL); -- Llamada entre Persona 9 y Persona 10

INSERT INTO `tipo_de_notificaciones` (`tipo`, `created_at`, `updated_at`, `deleted_at`)
VALUES
('Mensaje', NOW(), NOW(), NULL),         -- Notificación de tipo Mensaje
('Comentario', NOW(), NOW(), NULL),      -- Notificación de tipo Comentario
('Me gusta', NOW(), NOW(), NULL),        -- Notificación de tipo Me gusta
('Mención', NOW(), NOW(), NULL),         -- Notificación de tipo Mención
('Evento', NOW(), NOW(), NULL);          -- Notificación de tipo Evento

INSERT INTO `notificaciones` (`persona_id`, `tipo_id`, `created_at`, `updated_at`, `deleted_at`)
VALUES
(1, 1, NOW(), NOW(), NULL),  -- Notificación de tipo 1 (Mensaje) para la persona 1
(2, 2, NOW(), NOW(), NULL),  -- Notificación de tipo 2 (Comentario) para la persona 2
(3, 3, NOW(), NOW(), NULL),  -- Notificación de tipo 3 (Me gusta) para la persona 3
(4, 4, NOW(), NOW(), NULL),  -- Notificación de tipo 4 (Mención) para la persona 4
(5, 5, NOW(), NOW(), NULL);  -- Notificación de tipo 5 (Evento) para la persona 5





