insert into cliente (nombre, contacto, direccion, historial_alquilar)
values 
	('cliente1', 12345, 'direccion1', '{pelicula1}'),
	('cliente2', 123456, 'direccion2', '{pelicula2}'),
	('cliente3', 1234567, 'direccion3', '{pelicula3}'),
	('cliente4', 1234568, 'direccion4', '{pelicula4}'),
	('cliente5', 1234569, 'direccion5', '{pelicula5}'),
	('cliente6', 234567, 'direccion6', '{pelicula6}'),
	('cliente7', 234568, 'direccion7', '{pelicula7}'),
	('cliente8', 234569, 'direccion8', '{pelicula8}'),
	('cliente9', 234566, 'direccion9', '{pelicula9}'),
	('cliente10', 234565, 'direccion10', '{pelicula10}');

-- Al menos 15 películas de diferentes géneros.
insert into pelicula (titulo, genero, director, anio_lanzamiento, disponibilidad, precio_alquiler)
values 
	('Pelicula1', '{Comedia}', 'director1', default, default, 10000),
	('Pelicula2', '{terror}', 'director2', default, false, 20000),
	('Pelicula3', '{romance}', 'director3', default, default, 30000),
	('Pelicula4', '{accion}', 'director4', default, default, 40000),
	('Pelicula5', '{reflexion}', 'director5', default, default, 50000),
	('Pelicula6', '{animacion}', 'director6', default, default, 60000),
	('Pelicula7', '{filosofica}', 'director7', default, default, 70000),
	('Pelicula8', '{muerte}', 'director8', default, default, 80000),
	('Pelicula9', '{policial}', 'director9', default, default, 90000),
	('Pelicula10', '{dinero}', 'director10', default, default, 100000),
	('Pelicula11' , '{programacion}', 'director11', default, default, 110000),
	('Pelicula12', '{intrusivo}', 'director12', default, false, 120000),
	('Pelicula13', '{personal}', 'director13', default, default, 130000),
	('Pelicula14', '{ficcion}', 'director14', default, false, 140000),
	('Pelicula15', '{fantacia}', 'director15', default, default, 150000);

-- Al menos 10 registros de alquileres y pagos asociados.

create table alquiler (
	id serial primary key,
	id_cliente int,
	id_pelicula int,
	id_sucursal int,
	fecha_inicio timestamp default current_date,
	fecha_devolucion timestamp default current_date,
	costo_total decimal(10,2),
	foreign key (id_cliente) references cliente(id),
	foreign key (id_pelicula) references pelicula(id),
	foreign key (id_sucursal) references sucursal(id)
);

insert into alquiler (id_cliente, id_pelicula, id_sucursal, fecha_inicio, fecha_devolucion, costo_total)
values 
	(1, 1, 21, default, default, 10000),
	(2, 2, 22, default, default, 20000),
	(3, 3, 23, default, default, 30000),
	(4, 4, 24, default, default, 40000),
	(5, 5, 25, default, default, 50000),
	(6, 6, 26, default, default, 60000),
	(7, 7, 27, default, default, 70000),
	(8, 8, 28, default, default, 80000),
	(9, 9, 29, default, default, 90000),
	(10, 10, 30, default, default, 100000);