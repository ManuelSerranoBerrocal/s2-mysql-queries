-- consultas DB_Tienda
-- 1. Lista el nombre de todos los productos que hay en la tabla producto.
select nombre as Nombre_Producto
from producto;


-- 2. Lista los nombres y los precios de todos los productos de la tabla producto.
select nombre,
	precio
from producto;


-- 3. Lista todas las columnas de la tabla producto.
select *
from producto;


-- 4. Lista el nombre de los productos, el precio en euros (precio_eur) y el precio en dólares estadounidenses (precio_usd) con un tipo de cambio de 1 € = 1 $.
select nombre,
	concat(precio, " €") as precio_eur,
	concat(precio * 1, " $") as precio_usd
from producto;


-- 5. Lista el nombre de los productos, el precio en euros y el precio en dólares estadounidenses 
-- (con un tipo de cambio de 1 € = 1,1 $ y redondeando el resultado a dos cifras decimales). 
-- Utiliza los siguientes alias para las columnas: nombre del producto, euros, dólares.
select nombre as "nombre del producto",
	round(precio, 2) as euros,
	round(precio * 1.1, 2) as dolares
from producto;


-- 6. Lista los nombres (nombre) y los precios de todos los productos de la tabla producto, convirtiendo los nombres a mayúsculas.
select upper(nombre) as nombre,
	precio
from producto;


-- 7. Lista los nombres (nombre) y los precios (precio) de los productos de la tabla producto, convirtiendo los nombres a minúsculas.
select lower(nombre) as nombre,
	precio
from producto;


-- 8. Lista el nombre de todos los fabricantes en una columna, y en otra columna obtén en mayúsculas los dos primeros caracteres del nombre del fabricante (iniciales).
select nombre,
	substring(upper(nombre), 1, 2) as iniciales
from fabricante;


-- 9. Lista los nombres y los precios de los productos, redondeando el valor del precio (precio).
select nombre,
	round(precio) as precio
from producto;


-- 10. Lista los nombres y los precios de todos los productos (precio truncado) de la tabla producto, truncando el valor del precio para mostrarlo sin ninguna cifra decimal.
select nombre,
	truncate(precio, 0) as "precio truncado"
from producto;


-- 11. Muestra una lista con los códigos de los fabricantes que aparecen en la tabla producto, incluyendo posibles repeticiones.
select codigo_fabricante
from producto;


-- 12. Lista el código de los fabricantes que tienen productos en la tabla producto, eliminando los códigos que aparecen repetidos.
select distinct codigo_fabricante
from producto;


-- 13. Lista los nombres de los fabricantes ordenados de manera ascendente.
select nombre
from fabricante
order by nombre asc;


-- 14. Lista los nombres de los fabricantes ordenados de manera descendente.
select nombre
from fabricante
order by nombre desc;


-- 15. Lista los nombres y los precios de los productos ordenados, en primer lugar, 
-- por el nombre de manera ascendente y, en segundo lugar, por el precio de manera descendente.
select nombre,
	precio
from producto
order by nombre asc,
	precio desc;


-- 16. Devuelve una lista con las 5 primeras filas de la tabla fabricante.
select *
from fabricante
limit 5;


-- 17. Devuelve una lista con 2 filas a partir de la cuarta fila de la tabla fabricante. 
-- La cuarta fila también debe incluirse en la respuesta.
select *
from fabricante
limit 2 offset 3;


-- OTRA MANERA SIN OFFSET
select *
from fabricante
limit 3, 2;


-- 18. Lista el nombre y el precio del producto más barato. (Utiliza solamente las cláusulas ORDER BY y LIMIT).
select nombre,
	precio
from producto
order by precio asc
limit 1;


-- 19. Lista el nombre y el precio del producto más caro. (Utiliza solamente las cláusulas ORDER BY y LIMIT).
select nombre,
	precio
from producto
order by precio desc
limit 1;


-- 20. Lista el nombre de todos los productos cuyo código de fabricante sea igual a 2.
select nombre
from producto
where codigo_fabricante = 2;


-- 21. Devuelve una lista con el nombre del producto, precio y nombre del fabricante 
-- de todos los productos de la base de datos.
select p.nombre,
	p.precio,
	f.nombre as fabricante
from producto p
	join fabricante f on p.codigo_fabricante = f.codigo;


-- 22. Lista todos los productos con nombre, precio y nombre del fabricante ordenados alfabéticamente.
select p.nombre,
	p.precio,
	f.nombre as fabricante
from producto p
	join fabricante f on p.codigo_fabricante = f.codigo
order by p.nombre asc;


-- 23. Devuelve una lista con el código del producto, nombre del producto, código del fabricante y nombre del fabricante, de todos los productos de la base de datos.
select p.codigo,
	p.nombre,
	p.codigo_fabricante,
	f.nombre as fabricante
from producto p
	join fabricante f on p.codigo_fabricante = f.codigo;


-- 24. Devuelve el nombre, el precio y el nombre del fabricante del producto más barato.
select p.nombre,
	p.precio,
	f.nombre as fabricante
from producto p
	join fabricante f on p.codigo_fabricante = f.codigo
order by p.precio asc
limit 1;


-- 25. Devuelve el nombre del producto, el precio y el nombre de su fabricante del producto más caro.
select p.nombre,
	p.precio,
	f.nombre as fabricante
from producto p
	join fabricante f on p.codigo_fabricante = f.codigo
order by p.precio desc
limit 1;


-- 26. Devuelve una lista con nombre y precio de todos los productos del fabricante Lenovo.
select p.nombre,
	p.precio
from producto p
	join fabricante f on p.codigo_fabricante = f.codigo
where f.nombre = 'lenovo';
-- 27. Devuelve una lista con nombre y precio de todos los productos del fabricante Crucial que tengan un precio mayor que 200 €.
select nombre,
	precio
from producto
where codigo_fabricante = (
		select codigo
		from fabricante
		where nombre = 'crucial'
	)
	and precio > 200;


-- 28. Devuelve un listado con nombre, precio y nombre del fabricante de todos 
-- los productos de los fabricantes Asus, Hewlett-Packard y Seagate. Sin utilizar el operador IN.
select p.nombre,
	p.precio,
	f.nombre as fabricante
from producto p
	join fabricante f on p.codigo_fabricante = f.codigo
where f.nombre = 'asus'
	or f.nombre = 'hewlett-packard'
	or f.nombre = 'seagate';


-- 29. Devuelve un listado con nombre, precio y nombre del fabricante de todos los productos de los fabricantes Asus, Hewlett-Packard y Seagate. Utilizando el operador IN.
select p.nombre,
	p.precio,
	f.nombre as fabricante
from producto p
	join fabricante f on p.codigo_fabricante = f.codigo
where f.nombre in ('asus', 'hewlett-packard', 'seagate');


-- 30. Devuelve un listado con el nombre, el precio y el nombre del fabricante 
-- de los productos cuyo nombre de fabricante termine en la letra 'e'.
select p.nombre,
	p.precio,
	f.nombre as fabricante
from producto p
	join fabricante f on p.codigo_fabricante = f.codigo
where f.nombre like '%e';


-- 31. Devuelve un listado con el nombre del producto, su precio y el nombre del fabricante, 
-- para todos aquellos productos cuyos fabricantes contienen la letra 'w' en su nombre.
select p.nombre,
	p.precio,
	f.nombre as fabricante
from producto p
	join fabricante f on p.codigo_fabricante = f.codigo
where f.nombre like '%w%';


-- 32. Devuelve un listado con el nombre del producto, su precio y el nombre del fabricante, 
-- para todos los productos con un precio igual o superior a 180 €. Ordena los resultados primero 
-- por el precio en orden descendente y después por el nombre del producto en orden ascendente.
select p.nombre,
	p.precio,
	f.nombre as fabricante
from producto p
	join fabricante f on p.codigo_fabricante = f.codigo
where p.precio >= 180
order by p.precio desc,
	p.nombre asc;


-- 33. Devuelve un listado con el código y el nombre del fabricante, solamente de 
-- aquellos fabricantes que tienen productos asociados en la base de datos.
select distinct f.codigo,
	f.nombre
from fabricante f
	join producto p on f.codigo = p.codigo_fabricante;


-- 34. Devuelve un listado de todos los fabricantes que existen en la base de datos, 
-- junto con los productos que tiene cada uno de ellos. Incluye también los fabricantes 
-- que no tienen ningún producto. Muestra el nombre del fabricante y el nombre del producto.
select f.nombre as fabricante,
	p.nombre as producto
from fabricante f
	left join producto p on f.codigo = p.codigo_fabricante;


-- 35. Devuelve un listado donde solo aparezcan los nombres de los fabricantes que no tienen ningún producto asociado.
select f.nombre
from fabricante f
	left join producto p on f.codigo = p.codigo_fabricante
where p.codigo is null;


-- 36. Devuelve todos los productos del fabricante Lenovo. (Sin utilizar INNER JOIN).
select *
from producto
where codigo_fabricante = (
		select codigo
		from fabricante
		where nombre = 'lenovo'
	);


-- 37. Devuelve todos los datos de los productos que tienen el mismo precio que 
-- el producto más caro del fabricante Lenovo. (Sin usar INNER JOIN).
select *
from producto
where precio = (
		select max(precio)
		from producto
		where codigo_fabricante = (
				select codigo
				from fabricante
				where nombre = 'lenovo'
			)
	);


-- 38. Lista el nombre del producto más caro del fabricante Lenovo.
select nombre
from producto
where codigo_fabricante = (
		select codigo
		from fabricante
		where nombre = 'lenovo'
	)
order by precio desc
limit 1;


-- 39. Lista el nombre del producto más barato del fabricante Hewlett-Packard.
select nombre
from producto
where codigo_fabricante = (
		select codigo
		from fabricante
		where nombre = 'hewlett-packard'
	)
order by precio asc
limit 1;


-- 40. Devuelve todos los productos de la base de datos que tienen un precio mayor o igual al producto más caro del fabricante Lenovo.
select *
from producto
where precio >= (
		select max(p.precio)
		from producto p
			join fabricante f on p.codigo_fabricante = f.codigo
		where f.nombre = 'lenovo'
	);

	
-- 41. Lista todos los productos del fabricante Asus que tienen un precio superior al precio medio de todos sus productos.
select p.*
from producto p
	join fabricante f on p.codigo_fabricante = f.codigo
where f.nombre = 'asus'
	and p.precio > (
		select avg(precio)
		from producto
		where codigo_fabricante = f.codigo
	);