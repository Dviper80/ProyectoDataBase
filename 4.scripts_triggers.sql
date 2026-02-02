-- Triggers

DELIMITER //
-- comprueba si la persona ha superado el cupo de publicaciones en caso de no estar suscrita
CREATE OR REPLACE TRIGGER suscripciones_publicacion 
BEFORE INSERT ON publicaciones 
FOR EACH ROW
BEGIN
	DECLARE estado_sus BOOLEAN DEFAULT(true);
	DECLARE num_pub INT;	
	-- llamamos a la función esta_suscrito
	SELECT esta_suscrito(NEW.cuentaId) INTO estado_sus;
	SELECT nPublicacionesCuentaHoy(NEW.cuentaId) INTO num_pub;
	if estado_sus=FALSE and num_pub>=2 then
		SIGNAL SQLSTATE '45000' 
		SET MESSAGE_TEXT = "Limite de publicaciones diarias alcanzadas";
	END if;
END;
//

DELIMITER ;

DELIMITER //
-- comprueba si la persona ha llenado su cajón en caso de no estar suscrita
CREATE OR REPLACE TRIGGER suscripciones_cajon BEFORE INSERT ON guardados FOR EACH ROW
BEGIN
	DECLARE estado_sus BOOLEAN DEFAULT(true);
	DECLARE num_cajon INT;	
	-- llamamos a la función de comprobar el estado de suscripción	
	SELECT esta_suscrito(NEW.cuentaId) INTO estado_sus;
	SELECT guardadosPorIdDado(NEW.cuentaId) into num_cajon;
	if estado_sus=FALSE and num_cajon>=100 then
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = "Limite de cajón";
	END if;
END

//
DELIMITER ;

DELIMITER //
-- comprueba si el usuario tiene la edad mínima para registrarse
CREATE or REPLACE TRIGGER edad_minima
BEFORE INSERT ON usuarios
FOR EACH ROW
BEGIN
IF TIMESTAMPDIFF(YEAR, NEW.fechaNac, CURDATE()) <= 13 THEN
SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Muy joven';
END IF;
END

//
DELIMITER ;




-- Un usuario no puede ser administrador y cuenta a la vez

DELIMITER //
CREATE OR REPLACE TRIGGER cuentaNoAdministrador BEFORE INSERT ON cuentas FOR EACH ROW 
BEGIN
	IF(EXISTS(SELECT 1 FROM administrador WHERE administrador.usuarioId = NEW.usuarioId)) THEN 
	SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Un usuario no puede ser administrador y cuenta a la vez';
	END IF;
END //
DELIMITER ;




-- Un usuario no puede ser cuenta y administrador a la vez

DELIMITER //
CREATE OR REPLACE TRIGGER AdministradorNoCuenta BEFORE INSERT ON administrador FOR EACH ROW
BEGIN
	IF(EXISTS(SELECT 1 FROM cuentas WHERE cuentas.usuarioId = NEW.usuarioId))THEN 
	SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Un usuario no puede ser cuenta y administrador a la vez';
	END IF;
END //
DELIMITER ;
