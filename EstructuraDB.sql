create table cliente (
	id serial primary key,
	nombre varchar(100) not null,
	contacto int unique not null,
	direccion varchar(255),
	historial_alquilar text[] 
);

create table pelicula (
	id serial primary key,
	titulo varchar(100) not null,
	genero text[] not null,
	director varchar(100) not null,
	anio_lanzamiento timestamp default current_date,
	disponibilidad boolean default true,
	precio_alquiler decimal(10,2) not null
);

create table sucursal (
	id serial primary key,
	id_cliente int,
	id_pelicula int,
	ubicacion varchar(100),
	fecha_pago timestamp default current_date,
	monto decimal(10,2),
	foreign key (id_cliente) references cliente(id),
	foreign key (id_pelicula) references pelicula(id)
);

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

create table inventario (
	id serial primary key,
	id_pelicula int,
	id_sucursal int,
	cantidad int,
	foreign key (id_pelicula) references pelicula(id),
	foreign key (id_sucursal) references sucursal(id)
);