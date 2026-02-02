-- GANACIAS ORDENADAS POR MES Y AÑO


SELECT month(cuentassuscripciones.fechaInicio),
YEAR(cuentassuscripciones.fechaInicio), 
sum(cuentassuscripciones.precio) 
	FROM cuentassuscripciones 
		GROUP BY Year(cuentassuscripciones.fechaInicio) desc,month(cuentassuscripciones.fechaInicio) ASC;



-- 3 creadores con publicaciones mas guardadas del año pasado


SELECT usuarios.nombre, 
COUNT(*) as Guardaditos 
	FROM cuentas JOIN publicaciones ON publicaciones.cuentaId=cuentas.cuentaId 
	JOIN guardados ON guardados.publicacionId=publicaciones.publicacionId
	JOIN usuarios ON usuarios.usuarioId=cuentas.usuarioId	
		WHERE(YEAR (publicaciones.fechaHora) = YEAR (CURDATE() )-1) 
		GROUP BY cuentas.cuentaId 
		ORDER BY guardaditos 
		DESC LIMIT 3;
		
		
		
-- Vista de anidacion usuario publicacion

CREATE OR REPLACE VIEW vista AS
SELECT cuentas.cuentaId AS cuentaId ,publicaciones.publicacionId AS pubId,usuarios.nombre, publicaciones.titulo, publicaciones.descripcion, publicaciones.fechaHora
	FROM usuarios JOIN cuentas ON (cuentas.usuarioId=usuarios.usuarioId)
	JOIN publicaciones ON (publicaciones.cuentaId=cuentas.cuentaId);
	
	
-- Numero de comentarios del autor con el max numero de likes

SELECT COUNT(*) AS num_comentarios, creadorMasLikes() FROM vista JOIN comentarios ON (vista.cuentaId=comentarios.cuentaId) 
	WHERE (comentarios.cuentaId = creadorMasLikes());





-- publicaciones que no se han comentado
SELECT publicaciones.titulo
FROM publicaciones
LEFT JOIN comentarios ON comentarios.publicacionId = publicaciones.publicacionId
WHERE comentarios.publicacionId IS NULL;



-- usuario que ha guardado más publicaciones
SELECT usuarios.nombre, COUNT(guardados.guardadoId) AS contados
FROM usuarios
JOIN cuentas ON cuentas.usuarioId = usuarios.usuarioId
JOIN guardados ON guardados.cuentaId = cuentas.cuentaId
GROUP BY usuarios.usuarioId
ORDER BY COUNT(guardados.guardadoId) DESC 
LIMIT 1;



-- usuario que ha guardado más publicaciones en el último año
SELECT usuarios.nombre, COUNT(guardados.guardadoId) AS contados
FROM usuarios
JOIN cuentas ON cuentas.usuarioId = usuarios.usuarioId
JOIN guardados ON guardados.cuentaId = cuentas.cuentaId
WHERE guardados.fechaHora >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
GROUP BY usuarios.usuarioId
ORDER BY COUNT(guardados.guardadoId) DESC 
LIMIT 1;



-- publicaciones que no han sido visualizadas por ningún menor de 35 años

SELECT publicaciones.titulo
FROM publicaciones
WHERE publicaciones.publicacionId NOT IN (
	SELECT publicaciones.publicacionId 
	FROM publicaciones
	JOIN visualizaciones ON visualizaciones.publicacionId = publicaciones.publicacionId
	JOIN cuentas ON cuentas.cuentaId = visualizaciones.cuentaId
	JOIN usuarios ON usuarios.usuarioId = cuentas.usuarioId
	WHERE TIMESTAMPDIFF(YEAR, usuarios.fechaNac, CURDATE()) <35
);

