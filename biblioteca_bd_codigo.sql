-- borramos el schema public

DROP SCHEMA public;

-- creamos el esquema para la base de datos

CREATE SCHEMA IF NOT EXISTS biblioteca;

-- creacion del enum para nombre_categoria

CREATE TYPE biblioteca.nombre_categoria AS ENUM (
	'Novela',
	'Historia',
	'Ciencia',
	'Infantil'
);

-- creacion de la entidad independiente autores

CREATE TABLE IF NOT EXISTS biblioteca.autores(
Id_autor INT UNIQUE NOT NULL primary key,
Nombre_autor VARCHAR (50) NOT NULL,
Pais VARCHAR (50) NOT NULL,
Fecha_nacimiento DATE NOT NULL
);

-- creacion de la entidad independiente categorias

CREATE TABLE IF NOT EXISTS biblioteca.categorias(
Id_categoria INT UNIQUE NOT NULL primary key,
Nombre biblioteca.nombre_categoria NOT NULL DEFAULT 'Historia'
);

-- creacion de la entidad dependiente multiple libro 

CREATE TABLE IF NOT EXISTS biblioteca.libros(
Id_libro INT UNIQUE NOT NULL primary key,
Titulo_libro VARCHAR (60) NOT NULL,
Año_public INT NOT NULL,
Numero_paginas INT NOT NULL,
Id_categoria INT NOT NULL,
Id_autor INT NOT NULL, 

CONSTRAINT FK_categoria FOREIGN KEY (Id_categoria) REFERENCES biblioteca.categorias(Id_categoria),
CONSTRAINT FK_autor FOREIGN KEY (Id_autor) REFERENCES biblioteca.autores(Id_autor)
);