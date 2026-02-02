-- Inserting 10 users into the Usuarios table
INSERT INTO Usuarios (nombre, mail, contraseña, fechaNac, fotoPerfil) VALUES
('Juan Perez', 'juan.perez@example.com', 'password123', '1990-01-15', 'foto1.jpg'),
('Maria Lopez', 'maria.lopez@example.com', 'password123', '1992-02-20', 'foto2.jpg'),
('Carlos Garcia', 'carlos.garcia@example.com', 'password123', '1988-03-10', 'foto3.jpg'),
('Ana Martinez', 'ana.martinez@example.com', 'password123', '1995-04-25', 'foto4.jpg'),
('Luis Rodriguez', 'luis.rodriguez@example.com', 'password123', '1985-05-30', 'foto5.jpg'),
('Sofia Hernandez', 'sofia.hernandez@example.com', 'password123', '1993-06-15', 'foto6.jpg'),
('Pedro Sanchez', 'pedro.sanchez@example.com', 'password123', '1991-07-22', 'foto7.jpg'),
('Laura Torres', 'laura.torres@example.com', 'password123', '1994-08-18', 'foto8.jpg'),
('Admin1', 'admin1@example.com', 'adminpassword', '1980-09-05', 'admin1.jpg'),
('Admin2', 'admin2@example.com', 'adminpassword', '1982-10-12', 'admin2.jpg');

-- Inserting accounts for the 8 regular users
INSERT INTO Cuentas (usuarioId) VALUES
(1), -- Juan Perez
(2), -- Maria Lopez
(3), -- Carlos Garcia
(4), -- Ana Martinez
(5), -- Luis Rodriguez
(6), -- Sofia Hernandez
(7), -- Pedro Sanchez
(8); -- Laura Torres

-- Inserting administrators for the 2 admin users
INSERT INTO Administrador (usuarioId) VALUES
(9), -- Admin1
(10); -- Admin2

INSERT INTO suscripciones(precio, duracion) VALUES (3.99, 30);

INSERT INTO CuentasSuscripciones (cuentaId, suscripcionId, fechaInicio, fechaFin, precio) VALUES
(1, 1, '2024-03-03', '2024-04-02', 3.99),
(2, 1, '2023-05-13', '2023-06-12', 3.99),
(3, 1, '2024-04-23', '2024-05-22', 3.99),
(4, 1, '2024-11-07', '2024-12-06', 3.99),
(4, 1, '2024-12-06', '2025-01-05', 3.99);

INSERT INTO generos(nombre) VALUES('naturaleza'), ('animales'),('comida');

-- Supongamos que los géneros tienen los siguientes IDs:
-- 'naturaleza' -> generoId = 1
-- 'animales' -> generoId = 2
-- 'comida' -> generoId = 3

INSERT INTO publicaciones (cuentaId, titulo, descripcion, fechaHora) VALUES 
(1, 'Explorando la Naturaleza', 'Un viaje a los parques nacionales más impresionantes.', '2023-01-15 15:45:10'),
(2, 'La Vida Silvestre', 'Un vistazo a los animales que habitan en nuestros bosques.', '2023-02-20 11:30:45'),
(3, 'Delicias Culinarias', 'Recetas fáciles y deliciosas para disfrutar en casa.', '2023-03-10 18:00:00'),
(4,'Conservación del Medio Ambiente', 'La importancia de cuidar nuestro planeta.', '2023-04-05 13:22:15'),
(5, 'Explorando Nuevos Horizontes', 'Una aventura emocionante en la naturaleza.', '2023-10-01 17:35:55'),
(6, 'Cocinando con Amor', 'Recetas fáciles para disfrutar en familia.', '2023-10-02 14:50:20'),
(7, 'Viaje a la Historia', 'Descubriendo los secretos de las antiguas civilizaciones.', '2023-10-03 12:15:30'),
(8, 'Una paella', 'La mejor comida del puble', '2023-10-04 16:10:05');

INSERT INTO Imagenes (publicacionId, direccion) VALUES 
(1, 'imagen1.jpg'), 
(2, 'imagen2.jpg'), 
(3, 'imagen3.jpg'),
(4, 'imagen4.jpg'), 
(5, 'imagen5.jpg'), 
(6, 'imagen6.jpg'),
(7, 'imagen7.jpg'), 
(8, 'imagen8.jpg');

INSERT INTO PublicacionesGeneros (publicacionId, generoId) VALUES
(1, 1),  -- Explorando la Naturaleza -> naturaleza
(2, 2),  -- La Vida Silvestre -> animales
(3, 3),  -- Delicias Culinarias -> comida
(4, 1),  -- Conservación del Medio Ambiente -> naturaleza
(5, 1),  -- Explorando Nuevos Horizontes -> naturaleza
(6, 3),  -- Cocinando con Amor -> comida
(7, 1),  -- Viaje a la Historia -> naturaleza (this can vary, depending on the content)
(8, 3);  -- Una paella -> comida

INSERT INTO guardados(cuentaId, publicacionId, fechaHora) VALUES
(3, 4, '2023-04-07 13:43:12'), 
(5, 2, '2023-02-23 14:22:34');

INSERT INTO Valoraciones (cuentaId, publicacionId, upvote, downvote) VALUES
(1, 2, TRUE, FALSE),  -- Juan Perez upvoted the first publication
(2, 3, FALSE, TRUE),  -- Maria Lopez downvoted the second publication
(3, 2, TRUE, TRUE);  

INSERT INTO Comentarios (cuentaId, publicacionId, fechaHora, contenido) VALUES
(6, 1, '2023-01-16 08:30:00', 'Impresionante viaje a la naturaleza, ¡gracias por compartirlo!'),
(3, 2, '2023-02-21 09:15:00', 'Increíble ver todos esos animales en su hábitat natural.');

INSERT INTO Compartidos (cuentaId, publicacionId, fechaHora) VALUES
(5, 1, '2023-12-01 10:15:00'),  -- Luis Rodriguez shares the first publication
(6, 2, '2023-12-02 11:20:00'),  -- Sofia Hernandez shares the second publication
(7, 3, '2023-12-03 12:25:00'),  -- Pedro Sanchez shares the third publication
(8, 4, '2023-12-04 13:30:00');  -- Laura Torres shares the fourth publication

-- Valoraciones visualizations
INSERT INTO Visualizaciones (cuentaId, publicacionId, fechaHora) VALUES
(5, 1, '2023-12-05 09:00:00'),  -- Luis Rodriguez views publication 1
(6, 1, '2023-12-05 09:05:00'),  -- Sofia Hernandez views publication 1
(1, 2, '2023-12-05 09:10:00'),  -- Juan Perez views publication 2
(5, 2, '2023-12-05 09:15:00'),  -- Luis Rodriguez views publication 2
(6, 2, '2023-12-05 09:20:00'),  -- Sofia Hernandez views publication 2
(3, 2, '2023-12-05 09:25:00'),  -- Carlos Garcia views publication 2
(2, 3, '2023-12-05 09:30:00'),  -- Maria Lopez views publication 3
(7, 3, '2023-12-05 09:35:00'),  -- Pedro Sanchez views publication 3
(3, 4, '2023-12-05 09:40:00'),  -- Carlos Garcia views publication 4
(8, 4, '2023-12-05 09:45:00');  -- Laura Torres views publication 4






















#-----------------------------------------------------INSERTS DE ERRORES-------------------------------------------------------


/*

-- usuario menor de 13 años

INSERT INTO Usuarios (nombre, mail, contraseña, fechaNac, fotoPerfil) VALUES
('Pequeño Usuario', 'pequeno.usuario@example.com', 'password123', '2014-12-08', 'foto9.jpg'); 





-- mas de 3 publicaciones en el mismo dia sin suscripcion

INSERT INTO Usuarios (nombre, mail, contraseña, fechaNac, fotoPerfil) VALUES
('4publicaciones', '4usuariospublicaciones@example.com', 'password123', '2010-12-08', 'foto11.jpg');

INSERT INTO Cuentas (usuarioId) VALUES
((SELECT usuarioId FROM Usuarios WHERE nombre = '4publicaciones'));

INSERT INTO Publicaciones (cuentaId, titulo, descripcion, fechaHora) VALUES
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '4publicaciones')), 'Publicacion 1', 'Descripción de la Publicación 1', CURDATE() ),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '4publicaciones')), 'Publicacion 2', 'Descripción de la Publicación 2', CURDATE() ),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '4publicaciones')), 'Publicacion 3', 'Descripción de la Publicación 3', CURDATE() ),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '4publicaciones')), 'Publicacion 4', 'Descripción de la Publicación 4', CURDATE() );





-- mas de 3 publicaciones en el mismo día con suscripcion

INSERT INTO Usuarios (nombre, mail, contraseña, fechaNac, fotoPerfil) VALUES
('4publsuscrito', '4publsuscrito@example.com', 'password123', '2010-12-08', 'foto12.jpg');

INSERT INTO Cuentas (usuarioId) VALUES
((SELECT usuarioId FROM Usuarios WHERE nombre = '4publsuscrito'));


INSERT INTO CuentasSuscripciones (cuentaId, suscripcionId, fechaInicio, fechaFin, precio) VALUES
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '4publsuscrito')), 
 1, '2024-12-08', '2025-01-07', 9.99);

INSERT INTO Publicaciones (cuentaId, titulo, descripcion, fechaHora) VALUES
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '4publsuscrito')), 'Publicacion 1', 'Descripción de la Publicación 1', CURDATE() ),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '4publsuscrito')), 'Publicacion 2', 'Descripción de la Publicación 2', CURDATE() ),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '4publsuscrito')), 'Publicacion 3', 'Descripción de la Publicación 3', CURDATE() ),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '4publsuscrito')), 'Publicacion 4', 'Descripción de la Publicación 4', CURDATE() );





-- mas de 3 publicaciones en el mismo día con suscripcion caducada

INSERT INTO Usuarios (nombre, mail, contraseña, fechaNac, fotoPerfil) VALUES
('4publNoSusc', '4publnosusc@example.com', 'password123', '2010-12-08', 'foto13.jpg');

INSERT INTO Cuentas (usuarioId) VALUES
((SELECT usuarioId FROM Usuarios WHERE nombre = '4publNoSusc'));

INSERT INTO CuentasSuscripciones (cuentaId, suscripcionId, fechaInicio, fechaFin, precio) VALUES
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '4publNoSusc')), 
 1, '2023-11-08', '2023-12-07', 9.99);

INSERT INTO Publicaciones (cuentaId, titulo, descripcion, fechaHora) VALUES
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '4publNoSusc')), 'Publicacion 1', 'Descripción de la Publicación 1', CURDATE() ),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '4publNoSusc')), 'Publicacion 2', 'Descripción de la Publicación 2', CURDATE() ),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '4publNoSusc')), 'Publicacion 3', 'Descripción de la Publicación 3', CURDATE() ),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '4publNoSusc')), 'Publicacion 4', 'Descripción de la Publicación 4', CURDATE() );


-- 100 guardadas
-- cuenta que va a crear 100 publicaciones
INSERT INTO Usuarios (nombre, mail, contraseña, fechaNac, fotoPerfil) VALUES
('granCreador', 'grancreador@example.com', 'password123', '1985-05-25', 'foto14.jpg');
INSERT INTO Cuentas (usuarioId) VALUES
((SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'));

-- insertamos 100 publicaciones de dicha cuenta
INSERT INTO Publicaciones (cuentaId, titulo, descripcion, fechaHora) VALUES
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 1', 'Descripción de la Publicación 1', '2023-01-01 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 2', 'Descripción de la Publicación 2', '2023-01-02 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 3', 'Descripción de la Publicación 3', '2023-01-03 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 4', 'Descripción de la Publicación 4', '2023-01-04 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 5', 'Descripción de la Publicación 5', '2023-01-05 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 6', 'Descripción de la Publicación 6', '2023-01-06 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 7', 'Descripción de la Publicación 7', '2023-01-07 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 8', 'Descripción de la Publicación 8', '2023-01-08 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 9', 'Descripción de la Publicación 9', '2023-01-09 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 10', 'Descripción de la Publicación 10', '2023-01-10 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 11', 'Descripción de la Publicación 11', '2023-01-11 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 12', 'Descripción de la Publicación 12', '2023-01-12 10:00:00');

INSERT INTO Publicaciones (cuentaId, titulo, descripcion, fechaHora) VALUES
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 13', 'Descripción de la Publicación 13', '2023-01-13 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 14', 'Descripción de la Publicación 14', '2023-01-14 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 15', 'Descripción de la Publicación 15', '2023-01-15 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 16', 'Descripción de la Publicación 16', '2023-01-16 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 17', 'Descripción de la Publicación 17', '2023-01-17 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 18', 'Descripción de la Publicación 18', '2023-01-18 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 19', 'Descripción de la Publicación 19', '2023-01-19 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 20', 'Descripción de la Publicación 20', '2023-01-20 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 21', 'Descripción de la Publicación 21', '2023-01-21 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 22', 'Descripción de la Publicación 22', '2023-01-22 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 23', 'Descripción de la Publicación 23', '2023-01-23 10:00:00');

INSERT INTO Publicaciones (cuentaId, titulo, descripcion, fechaHora) VALUES
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 24', 'Descripción de la Publicación 24', '2023-01-24 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 25', 'Descripción de la Publicación 25', '2023-01-25 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 26', 'Descripción de la Publicación 26', '2023-01-26 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 27', 'Descripción de la Publicación 27', '2023-01-27 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 28', 'Descripción de la Publicación 28', '2023-01-28 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 29', 'Descripción de la Publicación 29', '2023-01-29 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 30', 'Descripción de la Publicación 30', '2023-01-30 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 31', 'Descripción de la Publicación 31', '2023-01-31 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 32', 'Descripción de la Publicación 32', '2023-02-01 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 33', 'Descripción de la Publicación 33', '2023-02-02 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 34', 'Descripción de la Publicación 34', '2023-02-03 10:00:00');

INSERT INTO Publicaciones (cuentaId, titulo, descripcion, fechaHora) VALUES
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 35', 'Descripción de la Publicación 35', '2023-02-04 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 36', 'Descripción de la Publicación 36', '2023-02-05 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 37', 'Descripción de la Publicación 37', '2023-02-06 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 38', 'Descripción de la Publicación 38', '2023-02-07 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 39', 'Descripción de la Publicación 39', '2023-02-08 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 40', 'Descripción de la Publicación 40', '2023-02-09 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 41', 'Descripción de la Publicación 41', '2023-02-10 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 42', 'Descripción de la Publicación 42', '2023-02-11 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 43', 'Descripción de la Publicación 43', '2023-02-12 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 44', 'Descripción de la Publicación 44', '2023-02-13 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 45', 'Descripción de la Publicación 45', '2023-02-14 10:00:00');

INSERT INTO Publicaciones (cuentaId, titulo, descripcion, fechaHora) VALUES
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 46', 'Descripción de la Publicación 46', '2023-02-15 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 47', 'Descripción de la Publicación 47', '2023-02-16 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 48', 'Descripción de la Publicación 48', '2023-02-17 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 49', 'Descripción de la Publicación 49', '2023-02-18 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 50', 'Descripción de la Publicación 50', '2023-02-19 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 51', 'Descripción de la Publicación 51', '2023-02-20 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 52', 'Descripción de la Publicación 52', '2023-02-21 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 53', 'Descripción de la Publicación 53', '2023-02-22 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 54', 'Descripción de la Publicación 54', '2023-02-23 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 55', 'Descripción de la Publicación 55', '2023-02-24 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 56', 'Descripción de la Publicación 56', '2023-02-25 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 57', 'Descripción de la Publicación 57', '2023-02-26 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 58', 'Descripción de la Publicación 58', '2023-02-27 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 59', 'Descripción de la Publicación 59', '2023-02-28 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 60', 'Descripción de la Publicación 60', '2023-03-01 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 61', 'Descripción de la Publicación 61', '2023-03-02 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 62', 'Descripción de la Publicación 62', '2023-03-03 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 63', 'Descripción de la Publicación 63', '2023-03-04 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 64', 'Descripción de la Publicación 64', '2023-03-05 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 65', 'Descripción de la Publicación 65', '2023-03-06 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 66', 'Descripción de la Publicación 66', '2023-03-07 10:00:00');

INSERT INTO Publicaciones (cuentaId, titulo, descripcion, fechaHora) VALUES
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 67', 'Descripción de la Publicación 67', '2023-03-08 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 68', 'Descripción de la Publicación 68', '2023-03-09 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 69', 'Descripción de la Publicación 69', '2023-03-10 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 70', 'Descripción de la Publicación 70', '2023-03-11 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 71', 'Descripción de la Publicación 71', '2023-03-12 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 72', 'Descripción de la Publicación 72', '2023-03-13 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 73', 'Descripción de la Publicación 73', '2023-03-14 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 74', 'Descripción de la Publicación 74', '2023-03-15 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 75', 'Descripción de la Publicación 75', '2023-03-16 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 76', 'Descripción de la Publicación 76', '2023-03-17 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 77', 'Descripción de la Publicación 77', '2023-03-18 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 78', 'Descripción de la Publicación 78', '2023-03-19 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 79', 'Descripción de la Publicación 79', '2023-03-20 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 80', 'Descripción de la Publicación 80', '2023-03-21 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 81', 'Descripción de la Publicación 81', '2023-03-22 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 82', 'Descripción de la Publicación 82', '2023-03-23 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 83', 'Descripción de la Publicación 83', '2023-03-24 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 84', 'Descripción de la Publicación 84', '2023-03-25 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 85', 'Descripción de la Publicación 85', '2023-03-26 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 86', 'Descripción de la Publicación 86', '2023-03-27 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 87', 'Descripción de la Publicación 87', '2023-03-28 10:00:00');

INSERT INTO Publicaciones (cuentaId, titulo, descripcion, fechaHora) VALUES
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 88', 'Descripción de la Publicación 88', '2023-03-29 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 89', 'Descripción de la Publicación 89', '2023-03-30 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 90', 'Descripción de la Publicación 90', '2023-03-31 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 91', 'Descripción de la Publicación 91', '2023-04-01 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 92', 'Descripción de la Publicación 92', '2023-04-02 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 93', 'Descripción de la Publicación 93', '2023-04-03 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 94', 'Descripción de la Publicación 94', '2023-04-04 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 95', 'Descripción de la Publicación 95', '2023-04-05 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 96', 'Descripción de la Publicación 96', '2023-04-06 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 97', 'Descripción de la Publicación 97', '2023-04-07 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 98', 'Descripción de la Publicación 98', '2023-04-08 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 99', 'Descripción de la Publicación 99', '2023-04-09 10:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador')), 'Publicacion 100', 'Descripción de la Publicación 100', '2023-04-10 10:00:00');


-- usuario no suscrito con mas de 100 publicaciones guardadas
INSERT INTO Usuarios (nombre, mail, contraseña, fechaNac, fotoPerfil) VALUES
('100guardadas', '100guardadas@example.com', 'password123', '1990-11-15', 'foto15.jpg');
INSERT INTO Cuentas (usuarioId) VALUES
((SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas'));

-- usuario guarda 101 publicaciones
INSERT INTO Guardados (cuentaId, publicacionId, fechaHora) VALUES
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 1' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-01 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 2' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-02 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 3' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-03 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 4' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-04 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 5' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-05 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 6' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-06 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 7' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-07 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 8' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-08 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 9' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-09 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 10' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-10 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 11' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-11 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 12' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-12 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 13' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-13 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 14' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-14 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 15' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-15 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 16' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-16 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 17' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-17 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 18' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-18 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 19' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-19 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 20' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-20 12:00:00');

INSERT INTO Guardados (cuentaId, publicacionId, fechaHora) VALUES
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 21' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-21 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 22' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-22 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 23' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-23 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 24' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-24 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 25' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-25 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 26' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-26 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 27' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-27 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 28' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-28 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 29' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-29 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 30' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-30 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 31' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-01-31 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 32' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-02-01 12:00:00');

INSERT INTO Guardados (cuentaId, publicacionId, fechaHora) VALUES
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 33' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-02-02 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 34' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-02-03 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 35' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-02-04 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 36' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-02-05 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 37' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-02-06 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 38' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-02-07 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 39' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-02-08 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 40' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-02-09 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 41' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-02-10 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 42' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-02-11 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 43' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-02-12 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 44' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-02-13 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 45' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-02-14 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 46' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-02-15 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 47' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-02-16 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 48' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-02-17 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 49' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-02-18 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 50' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-02-19 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 51' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-02-20 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 52' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-02-21 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 53' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-02-22 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 54' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-02-23 12:00:00');

INSERT INTO Guardados (cuentaId, publicacionId, fechaHora) VALUES
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 55' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-02-24 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 56' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-02-25 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 57' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-02-26 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 58' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-02-27 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 59' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-02-28 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 60' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-01 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 61' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-02 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 62' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-03 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 63' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-04 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 64' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-05 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 65' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-06 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 66' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-07 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 67' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-08 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 68' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-09 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 69' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-10 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 70' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-11 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 71' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-12 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 72' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-13 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 73' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-14 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 74' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-15 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 75' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-16 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 76' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-17 12:00:00');
INSERT INTO Guardados (cuentaId, publicacionId, fechaHora) VALUES
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 77' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-18 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 78' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-19 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 79' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-20 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 80' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-21 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 81' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-22 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 82' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-23 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 83' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-24 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 84' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-25 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 85' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-26 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 86' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-27 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 87' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-28 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 88' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-29 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 89' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-30 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 90' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-03-31 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 91' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-04-01 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 92' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-04-02 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 93' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-04-03 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 94' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-04-04 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 95' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-04-05 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 96' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-04-06 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 97' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-04-07 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 98' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-04-08 12:00:00');

INSERT INTO Guardados (cuentaId, publicacionId, fechaHora) VALUES
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 99' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-04-09 12:00:00'),
((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')), 
 (SELECT publicacionId FROM Publicaciones WHERE titulo = 'Publicacion 100' AND cuentaId = (SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = 'granCreador'))), 
 '2023-04-10 12:00:00'),
 ((SELECT cuentaId FROM Cuentas WHERE usuarioId = (SELECT usuarioId FROM Usuarios WHERE nombre = '100guardadas')),
 4, '2023-04-11 12:00:00');
*/
