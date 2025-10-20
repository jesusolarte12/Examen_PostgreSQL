--consultas SQL
--• Calcular los ingresos generados por cada sucursal en el último mes.

select s.id,  sum(s.monto)
from sucursal s
where s.fecha_pago >= current_date - interval '1 month'
group by s.id 

--• Consultar el cliente con el mayor monto total de pagos realizados.

select c.nombre "Nombre cliente", sum(s.monto) as Total_Monto 
from cliente c
join sucursal s on c.id = s.id_cliente
group by c.nombre 
order by Total_Monto desc
limit 1;

--• Obtener el porcentaje de películas alquiladas por género.

--• Identificar las sucursales con mayor número de transacciones de alquiler.

select s.id, sum(s.monto)
from alquiler a
join sucursal s on a.id_sucursal = s.id
group by s.id
order by s.monto desc;

--• Listar todas las películas disponibles para alquiler, incluyendo detalles
--como título, género y precio.

select p.titulo, p.genero, p.precio_alquiler, p.disponibilidad  
from pelicula p 
join alquiler a on a.id_pelicula = p.id 
where p.disponibilidad = true

--• Obtener el historial de alquileres de un cliente específico, incluyendo
--las fechas y los títulos de las películas.

select c.nombre, c.historial_alquilar, p.titulo, a.fecha_inicio, a.fecha_devolucion 
from cliente c 
join alquiler a on c.id = a.id_cliente 
join pelicula p on a.id_pelicula = p.id 
where c.id = 1;

--• Consultar las películas con precios de alquiler superiores a un valor
--especificado.

select *
from pelicula p 
where p.precio_alquiler = 10000
limit 10;

--• Listar las películas lanzadas en los últimos 5 años que están disponibles
--para alquiler.

select *
from pelicula p 
where p.anio_lanzamiento >= current_date - interval '5 year'