DELIMITER //

CREATE OR REPLACE FUNCTION calcularMaximoLikes()

RETURNS INT
DETERMINISTIC
BEGIN 
	DECLARE likesMaximos INT;
	
	-- Calcular el maximo de likes sumados por publicacion
	
	SELECT MAX(totalLikes) INTO likesMaximos
	FROM (
		SELECT publicacionId, COUNT(*) AS totalLikes
		FROM valoraciones
		WHERE upvote = TRUE AND downvote = FALSE
		GROUP BY publicacionId
	) AS likesPorPublicacion;
	
	RETURN likesMaximos;
END //

DELIMITER ;


-- Invocacion de la funcion

SELECT calcularMaximoLikes() AS MaxLikes;


DELIMITER //

CREATE or replace FUNCTION creadorMasLikes()
RETURNS INT
DETERMINISTIC 
BEGIN
    DECLARE maxLikes INT;
    DECLARE autorId INT;

    -- Usar la funcion calcularMaximoLikes para obtener el maximo de likes
    SET maxLikes = calcularMaximoLikes();

    -- Encontrar el autor que obtuvo el maximo numero de likes en el mes pasado
    SELECT c.usuarioId INTO autorId
    FROM (
        SELECT p.cuentaId, COUNT(*) AS totalLikes
        FROM valoraciones v
        JOIN publicaciones p ON v.publicacionId = p.publicacionId
        WHERE v.upvote = TRUE AND v.downvote = FALSE
        GROUP BY p.cuentaId
        HAVING totalLikes = maxLikes
        ORDER BY totalLikes DESC
        LIMIT 1
    ) AS topAutor
    JOIN cuentas c ON topAutor.cuentaId = c.cuentaId;

    RETURN autorId;
END //

DELIMITER ;


-- Invocacion de la funcion 
SELECT creadorMasLikes() AS autorID;

DELIMITER // 

	
CREATE OR REPLACE FUNCTION nPublicacionesCuentaHoy (pCuenta INT)

RETURNS INT
DETERMINISTIC
BEGIN

	DECLARE numPub INT;
	
	SELECT COUNT(*) FROM publicaciones p JOIN cuentas c WHERE 
	p.cuentaId = c.cuentaId AND 
	DAYOFYEAR(p.fechaHora) = DAYOFYEAR(CURDATE()) AND
	YEAR(p.fechaHora) = YEAR(CURDATE()) 		
			INTO numPub;
			
	RETURN numPub;
	
END //
delimiter ;

DELIMITER //

CREATE OR REPLACE PROCEDURE publicar (pCuenta INT, pImg VARCHAR(255), pDesc TEXT, pGenero VARCHAR(25), pTitulo VARCHAR(25))

BEGIN

	DECLARE currentGeneroId INT;
	DECLARE currentPublicacionId INT;
	
	START TRANSACTION;
	
	-- comprobamos que la información es válida
	IF NOT EXISTs (SELECT Cuentaid FROM cuentas WHERE cuentaId=pCuenta) then
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = "El usuario no existe o es un administrador";
	END IF;

	IF CHAR_LENGTH(pTitulo) = 0 THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = "El título está vacío";
	END IF;
	
	-- creo la publicacion y guardo la id
	INSERT INTO publicaciones (cuentaId, titulo, descripcion, fechaHora) VALUES
	(pCuenta, pTitulo, pDescripcion, CURDATE());
	SELECT LAST_INSERT_ID(publicaciones) INTO currentPublicacionId;
	
	-- creo el género si no existe y guardo la id
	IF NOT EXISTS (SELECT generos.nombre FROM generos WHERE generos.nombre=pGenero) then 
		INSERT INTO generos (nombre) VALUES (pGenero);
	END IF;
	
	SELECT generoId FROM generos WHERE nombre=pGenero INTO currentGeneroId;
	
	-- meto imágenes y generos
	
	INSERT INTO publicacionesgeneros (generoId, publicacionId) VALUES (currentGeneroId, currentPublicacionId);
	INSERT INTO imagenes (publicacionId, direccion) VALUES (currentPubliacionId, pImg);
	
	COMMIT;

END //

DELIMITER ;


DELIMITER //

CREATE OR REPLACE PROCEDURE crearUsuarioSuscrito (
pSuscripcion INT, pNombre VARCHAR(255), pFechaNac DATE, pMail VARCHAR(255), pFotoPerfil VARCHAR(255), pContraseña VARCHAR(255))

BEGIN

DECLARE nuevoUsuId INT;
DECLARE nuevoCuentId INT;
DECLARE precioSus DOUBLE(10,2);
DECLARE duracionSus INT;
DECLARE fechaFinSus DATE;

START TRANSACTION;

	-- inserta un usuario y guarda su id
	INSERT INTO usuarios (nombre, mail, contraseña, fechaNac, fotoPerfil) values
	(pNombre, pMail, pContraseña, pFechaNac, pFotoPerfil);
	SELECT LAST_INSERT_ID(usuarios) INTO nuevoUsuId;
	
	-- inserta una cuenta para el anterior usuario y guarda su id
	INSERT INTO cuentas (usuarioId) VALUES (nuevoUsuId);
	SELECT LAST_INSERT_ID(cuentas) INTO nuevoCuentId;
	
	-- guarda el precio y la fecha en la que acaba la suscripción que se va a crear
	SELECT precio FROM suscripciones WHERE suscripcionId=pSuscripcion INTO precioSus;
	SELECT duracion FROM suscripciones WHERE suscripcionId=pSuscripcion INTO duracionSus;
	SELECT DATE_ADD(CURDATE(),INTERVAL duracionSus DAY) INTO fechaFinSus;
	
	-- crea una suscripción con los datos anteriores para la cuenta recién creada
	INSERT INTO cuentassuscripciones (cuentaId, suscripcionId, fechaInicio, fechaFin, precio) values
	(nuevoCuentId, pSuscripcion, CURDATE(), fechaFinSus, precioSus);
	
	COMMIT;

END //

DELIMITER ;



DELIMITER //
-- Comprueba si una cuenta está suscrita
CREATE OR REPLACE FUNCTION esta_suscrito (CId INT) RETURNS boolean
BEGIN
	DECLARE estado_suscripcion BOOLEAN DEFAULT true;
	SET estado_suscripcion= EXISTS( SELECT cuentassuscripciones.fechaFin FROM cuentassuscripciones 
		WHERE(cuentassuscripciones.cuentaId=CId AND cuentassuscripciones.fechaFin>CURDATE()));
	RETURN estado_suscripcion;
END;
//

DELIMITER ;




-- FUNCTION saca la cantidad de publicaciones guardadas de una cuenta dada como parámetro
DELIMITER //

CREATE OR REPLACE FUNCTION 
	guardadosPorIdDado (cId INT) RETURNS INT
BEGIN
	DECLARE  cantGuardados INT;
	
	SELECT COUNT(guardados.guardadoId) INTO cantGuardados
	FROM guardados
	WHERE guardados.cuentaId = cId;
	
	RETURN cantGuardados;
	
END //

DELIMITER ;
