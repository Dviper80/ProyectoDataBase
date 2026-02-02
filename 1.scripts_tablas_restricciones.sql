DROP TABLE IF EXISTS Usuarios;
DROP TABLE IF EXISTS Cuentas;
DROP TABLE IF EXISTS Imagenes;
DROP TABLE IF EXISTS Publicaciones;
DROP TABLE IF EXISTS PublicacionesGeneros;
DROP TABLE IF EXISTS Generos;
DROP TABLE IF EXISTS suscripciones;
DROP TABLE IF EXISTS cuentassuscripciones;
DROP TABLE IF EXISTS Administrador;
DROP TABLE IF EXISTS Comentarios;
DROP TABLE IF EXISTS Guardados;
DROP TABLE IF EXISTS Visualizaciones;
DROP TABLE IF EXISTS Valoraciones;
DROP TABLE IF EXISTS Compartidos;

CREATE TABLE Usuarios(
	usuarioId INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	nombre VARCHAR(255) NOT NULL,
	mail VARCHAR(255) UNIQUE NOT NULL,
	contraseña VARCHAR(255) NOT NULL, CONSTRAINT Longitud_constraseña_minima CHECK(LENGTH(contraseña)>=8),
	fechaNac DATE NOT NULL,
	fotoPerfil VARCHAR(255)
);


CREATE TABLE Cuentas(
	cuentaId INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	usuarioId INT NOT NULL,
	FOREIGN KEY(usuarioId) REFERENCES Usuarios(usuarioId)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE
);


CREATE TABLE Administrador (
	administradorId INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	usuarioId INT NOT NULL,
	FOREIGN KEY(usuarioId) REFERENCES Usuarios(usuarioId)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE
);



CREATE TABLE Suscripciones(
	suscripcionId INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	precio DOUBLE(10,2) NOT NULL, CONSTRAINT precio_suscripcion CHECK (precio = 3.99),
	duracion INT
);


CREATE TABLE CuentasSuscripciones(
	cuentasSuscripcionesId INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	cuentaId INT NOT NULL,
	suscripcionId INT NOT NULL,
	fechaInicio DATE,
	fechaFin DATE,
	precio DOUBLE(10,2) NOT NULL,
	FOREIGN KEY (cuentaId) REFERENCES Cuentas(cuentaId)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE,
	FOREIGN KEY (suscripcionId) REFERENCES Suscripciones(suscripcionId)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE
);


CREATE TABLE Generos(
	generoId INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
	nombre VARCHAR(255) UNIQUE NOT NULL
);


CREATE TABLE Publicaciones(
	publicacionId INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	cuentaId INT NOT NULL,
	titulo VARCHAR(255) NOT NULL,
	descripcion TEXT,
	fechaHora DATETIME NOT NULL,
	FOREIGN KEY(cuentaId) REFERENCES Cuentas(cuentaId)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE
);


CREATE TABLE Imagenes(
	imagenId INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
	publicacionId INT NOT NULL,
	direccion VARCHAR(255) NOT NULL,
	FOREIGN KEY (publicacionId) REFERENCES publicaciones(publicacionId)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE
);


CREATE TABLE PublicacionesGeneros(
	publicacionGeneroId INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
	publicacionId INT NOT NULL,
	generoId INT NOT NULL,
	FOREIGN KEY (publicacionId) REFERENCES Publicaciones(publicacionId)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE,
	FOREIGN KEY (generoId) REFERENCES Generos(generoId)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE
);





CREATE TABLE Guardados (
	guardadoId INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	cuentaId INT NOT NULL,
	publicacionId INT NOT NULL,
	fechaHora DATETIME,
	FOREIGN KEY (cuentaId) REFERENCES Cuentas(cuentaId)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE,
	FOREIGN KEY (publicacionId) REFERENCES Publicaciones(publicacionId)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE,
	UNIQUE(cuentaId,publicacionId)
);



CREATE TABLE Visualizaciones (
	visualizacionId INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	cuentaId INT NOT NULL,
	publicacionId INT NOT NULL,
	fechaHora DATETIME,
	FOREIGN KEY (cuentaId) REFERENCES Cuentas(cuentaId)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE,
	FOREIGN KEY (publicacionId) REFERENCES Publicaciones(publicacionId)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE
    
);



CREATE or replace TABLE Valoraciones (
	valoracionId INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	cuentaId INT NOT NULL,
	publicacionId INT NOT NULL,
	upvote BOOLEAN,
	downvote BOOLEAN,
	FOREIGN KEY (cuentaId) REFERENCES Cuentas(cuentaId)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE,
	FOREIGN KEY (publicacionId) REFERENCES Publicaciones(publicacionId)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE,
	UNIQUE(cuentaId, publicacionId)
);



CREATE TABLE Compartidos (
	compartidoId INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	cuentaId INT NOT NULL,
	publicacionId INT NOT NULL,
	fechaHora DATETIME,
	FOREIGN KEY (cuentaId) REFERENCES Cuentas(cuentaId)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE,
	FOREIGN KEY (publicacionId) REFERENCES Publicaciones(publicacionId)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE
);


CREATE TABLE Comentarios(
	comentarioId INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	cuentaId INT NOT NULL,
	publicacionId INT NOT NULL,
	fechaHora DATETIME NOT NULL,
	contenido TEXT NOT NULL,
	FOREIGN KEY (cuentaId) REFERENCES Cuentas(cuentaId)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE,
	FOREIGN KEY (publicacionId) REFERENCES publicaciones(publicacionId)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE
);


CREATE TABLE Seguimientos(
	seguimientoId INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	seguidorId INT NOT NULL,
	seguidoId INT NOT NULL,
	FOREIGN KEY (seguidorId) REFERENCES Cuentas(cuentaId)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE,
   FOREIGN KEY (seguidoId) REFERENCES Cuentas(cuentaId)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE,
   UNIQUE(seguidorId, seguidoId)
);
