-- Resolución de enunciado del Proyecto Shakila

-- 1. Crea el esquema de la BBDD


-- ----------------------------------------------------------------------------------------------------


-- 2. Muestra los nombres de todas las películas con una clasif. por edades de ‘R’


select f.film_id , f.title 	, f.rating    --Selecciono las datos que preciso mostrar
from film f 
where rating = 'R'                        -- Aplico la condición que solicita el enuncuiado



-- ----------------------------------------------------------------------------------------------------


-- 3. Encuentra los nombres de los actores que tengan un “actor_id” entre 30
y 40


select a.actor_id , concat(a.first_name ,' ',a.last_name ) as full_name	
from actor a 
where	a.actor_id >= 30 and a.actor_id <= 40



-- ----------------------------------------------------------------------------------------------------

-- 4. Obtén las películas cuyo idioma coincide con el idioma original.


select f.film_id , f.title , f.language_id , f.original_language_id 
from film f 
where f.language_id = f.original_language_id 


-- ----------------------------------------------------------------------------------------------------

-- 5. Ordena las películas por duración de forma ascendente.

select *
from film f 
order by f.length  asc 



-- ----------------------------------------------------------------------------------------------------

-- 6.Encuentra el nombre y apellido de los actores que tengan ‘Allen’ en su apellido


select a.actor_id , concat(a.first_name ,' ', a.last_name ) as full_name
from actor a 
where a.last_name like '%ALLEN%'



-- ----------------------------------------------------------------------------------------------------

-- 7. Encuentra la cantidad total de películas en cada clasificación de la tabla “film” y muestra la clasificación junto con el recuento.


select f.rating , COUNT(f.film_id ) as cantidad_por_rating
from film f 
group by f.rating 
order by cantidad_por_rating desc



-- ----------------------------------------------------------------------------------------------------

-- 8. Encuentra el título de todas las películas que son ‘PG-13’ o tienen una duración mayor a 3 horas en la tabla film


select f.film_id , f.title , f.rating , f.length 
from film f 
where f.rating ='PG-13' or f.length > 180
order by f.length desc



-- ----------------------------------------------------------------------------------------------------

-- 9. Encuentra la variabilidad de lo que costaría reemplazar las películas.

select AVG(f.replacement_cost ) as avg_repleacement_cost, variance(f.replacement_cost ) as var_repleacement_cost
from film f 




-- ----------------------------------------------------------------------------------------------------

-- 10. Encuentra la mayor y menor duración de una película de nuestra BBDD

select MAX(f.length ) as mayor_duracion, MIN(f.length ) as menor_duracion
from film f 




-- ----------------------------------------------------------------------------------------------------

-- 11. Encuentra lo que costó el antepenúltimo alquiler ordenado por día.

select r.rental_id , r.rental_date , p.amount 
from rental r 
inner join payment p on p.rental_id =r.rental_id 
order by r.rental_date asc
limit 1
offset 2



-- ----------------------------------------------------------------------------------------------------

-- 12. Encuentra el título de las películas en la tabla “film” que no sean ni ‘NC-17’ ni ‘G’ en cuanto a su clasificación


select film_id , title , rating 
from film
where rating not in ('NC-17', 'G')
order by film.rating 



-- ----------------------------------------------------------------------------------------------------

-- 13. Encuentra el promedio de duración de las películas para cada clasificación de la tabla film y muestra la clasificación junto con el promedio de duración


select rating, avg(length ) as promedio_duracion
from film
group by film.rating 
order by promedio_duracion desc



-- ----------------------------------------------------------------------------------------------------

-- 14. Encuentra el título de todas las películas que tengan una duración mayor a 180 minutos

select f.film_id , f.title , f.length 
from film f 
where f.length > 180
order by f.length desc




-- ----------------------------------------------------------------------------------------------------

-- 15. ¿Cuánto dinero ha generado en total la empresa?

select SUM(amount) as monto_total
from payment p 



-- ----------------------------------------------------------------------------------------------------

-- 16. Muestra los 10 clientes con mayor valor de id.

select c.customer_id , concat(c.first_name ,' ', c.last_name ) as nombre_cliente
from customer c 
order by c.customer_id desc
limit 10




-- ----------------------------------------------------------------------------------------------------

-- 17. Encuentra el nombre y apellido de los actores que aparecen en la película con título ‘Egg Igby’.


select a.actor_id , concat(a.first_name , ' ', a.last_name ) as nombre_actor_completo, f.title as pelicula
from actor a 
left join film_actor fa on a.actor_id = fa.actor_id 
left join film f on fa.film_id = f.film_id
where f.title = 'EGG IGBY'




-- ----------------------------------------------------------------------------------------------------

-- 18. Selecciona todos los nombres de las películas únicos 


select title , count (title) as repeticion_nombre       --------REVISAR!!!-----------
from film 
group by film.title 
having count(title) = 1



-- ----------------------------------------------------------------------------------------------------

-- 19. Encuentra el título de las películas que son comedias y tienen una duración mayor a 180 minutos en la tabla “film”.


select film.film_id , title , c."name" , length 
from film
inner join film_category fc on film.film_id =fc.film_id 
inner join category c on c.category_id = fc.category_id 
where c."name" = 'Comedy' and length > 180




-- ----------------------------------------------------------------------------------------------------

-- 20. Encuentra las categorías de películas que tienen un promedio de duración superior a 110 minutos y muestra el nombre de la categoría junto con el promedio de duración.


select c."name"   , AVG(f.length ) as promedio_duracion
from category c 
left join film_category fc on c.category_id = fc.category_id
left join film f on f.film_id = fc.film_id 
group by "name" 
having Avg(f.length) > 110
order by promedio_duracion desc



-- ----------------------------------------------------------------------------------------------------

-- 21. ¿Cuál es la media de duración del alquiler de las películas?


with alquieres_con_devolucion as (                                                    -- Generamos una CTE solo con los alquileres que han sido devueltos, y calculamos el tiempo de alquiler
                                select * , (r.return_date - r.rental_date ) as tiempo_de_alquiler
                                from rental r 
                                where r.return_date  is not null 
)
select avg (tiempo_de_alquiler ) as tiempo_promedio_alquiler                   --- Calculamos el promedio del tiempo de alquiler
from alquieres_con_devolucion 



-- ----------------------------------------------------------------------------------------------------

-- 22. Crea una columna con el nombre y apellidos de todos los actores y actrices


select concat(a.first_name ,' ', a.last_name ) as nombre_completo
from actor a 




-- ----------------------------------------------------------------------------------------------------

-- 23. Números de alquiler por día, ordenados por cantidad de alquiler de forma descendente.


select  cast(r.rental_date as DATE) as fecha_alquiler  , count(r.rental_id ) as cantidad_alquileres   ---Para poder agrupar por fecha, necesito cambiar el formate de fecha y hora a solo fecha
from rental r 
group by fecha_alquiler 
order by cantidad_alquileres desc




-- ----------------------------------------------------------------------------------------------------

-- 24. Encuentra las películas con una duración superior al promedio.

select film_id , title , length 
from film
where length > ( select avg(film.length ) 
                   from film)
order by length desc



-- ----------------------------------------------------------------------------------------------------

-- 25. Averigua el número de alquileres registrados por mes.

with cte_fecha_alquiler as (
                        select cast(r.rental_date as DATE) as fecha_alquiler , r.rental_id 
                        from rental r 
)
select extract (month from fecha_alquiler ) as mes_aquiler, count (rental_id )
from cte_fecha_alquiler 
group by mes_aquiler 




-- ----------------------------------------------------------------------------------------------------

-- 26. Encuentra el promedio, la desviación estándar y varianza del total pagado


select AVG(p.amount ) as promedio_pagos, stddev(p.amount ) as Desv_est_pagos, variance(p.amount ) as var_
from payment p 




-- ----------------------------------------------------------------------------------------------------

-- 27. ¿Qué películas se alquilan por encima del precio medio?


select film.film_id,  title , avg(amount) as monto_promedio_pelicula
from film
left join inventory i on film.film_id = i.film_id
left join rental r on i.inventory_id = r.inventory_id
left join payment p on r.rental_id = p.rental_id
group by film.film_id 
having avg(amount) > ( select AVG(p.amount ) 
                            from payment p)
order by monto_promedio_pelicula desc



-- ----------------------------------------------------------------------------------------------------

-- 28. Muestra el id de los actores que hayan participado en más de 40 películas.


select a.actor_id , concat(a.first_name ,' ', a.last_name ) as nombre_completo, count(fa.film_id) as cant_peliculas
from actor a 
left join film_actor fa on a.actor_id = fa.actor_id
group by a.actor_id 
having count(fa.film_id ) > 40
order by cant_peliculas desc



-- ----------------------------------------------------------------------------------------------------

-- 29. Obtener todas las películas y, si están disponibles en el inventario, mostrar la cantidad disponible. 

select film.film_id , title , count(i.store_id ) as Cant_disponible        -- las que no estan disponibles las muestro como cantidad igual a cero
from film 
left join inventory i on film.film_id = i.film_id
group by film.film_id 
order by cant_disponible desc



-- ----------------------------------------------------------------------------------------------------

-- 30. Obtener los actores y el número de películas en las que ha actuado


select a.actor_id , concat(a.first_name ,' ', a.last_name ) as nombre_completo, count(fa.film_id) as cant_peliculas
from actor a 
left join film_actor fa on a.actor_id = fa.actor_id
group by a.actor_id 
order by cant_peliculas desc




-- ----------------------------------------------------------------------------------------------------

-- 31. Obtener todas las películas y mostrar los actores que han actuado en ellas, incluso si algunas películas no tienen actores asociados.


select f.film_id , f.title , a.actor_id , concat(a.first_name ,' ', a.last_name ) as nombre_completo
from film f 
right join film_actor fa on f.film_id = fa.film_id 
right join actor a on fa.actor_id = a.actor_id
order by f.film_id asc




-- ----------------------------------------------------------------------------------------------------

-- 32. Obtener todos los actores y mostrar las películas en las que han actuado, incluso si algunos actores no han actuado en ninguna película

select a.actor_id , concat(a.first_name ,' ', a.last_name ) as nombre_completo, f.film_id ,f.title 
from actor a 
left join film_actor fa on a.actor_id = fa.actor_id
left join film f on fa.film_id = f.film_id



-- ----------------------------------------------------------------------------------------------------

-- 33. Obtener todas las películas que tenemos y todos los registros de alquiler


select i.film_id , title , r.rental_id , r.rental_date 
from film
left join inventory i on film.film_id = i.film_id
left join rental r  on i.inventory_id = r.inventory_id                --- luego chequeo en los rental_id nulos como un chequeo extra



-- ----------------------------------------------------------------------------------------------------

-- 34.Encuentra los 5 clientes que más dinero se hayan gastado con nosotros.

select c.customer_id , concat(c.first_name ,' ', c.last_name ) as nombre_cliente, sum(p.amount ) as monto_total
from customer c 
inner join rental r on c.customer_id = r.customer_id
inner join payment p on r.rental_id = p.rental_id
group by c.customer_id 
order by monto_total desc
limit 5




-- ----------------------------------------------------------------------------------------------------

-- 35. Selecciona todos los actores cuyo primer nombre es 'Johnny'.


select a.actor_id , concat(a.first_name ,' ', a.last_name ) as nombre_completo
from actor a 
where a.first_name LIKE '%JOHNNY%'




-- ----------------------------------------------------------------------------------------------------

-- 36. Renombra la columna “first_name” como Nombre y “last_name” como Apellido

select a.actor_id , a.first_name  as Nombre, a.last_name  as Apellido
from actor a 




-- ----------------------------------------------------------------------------------------------------


-- 37. Encuentra el ID del actor más bajo y más alto en la tabla actor.

select a.actor_id , a.first_name as nombre, a.last_name as apellido
from actor a 
where a.actor_id in (
                       select MIN(a.actor_id )
                        from actor a  )
       or a.actor_id in (
                         select MAX(a.actor_id )
                        from actor a  )               
                        
 
                        
-- ----------------------------------------------------------------------------------------------------                        
                        
-- 38. Cuenta cuántos actores hay en la tabla “actor” 
 
 select count (a.actor_id ) as cantidad_actores
 from actor a 
 
 

 
 -- ----------------------------------------------------------------------------------------------------
 
-- 39. . Selecciona todos los actores y ordénalos por apellido en orden ascendente 
 
 select a.actor_id , a.first_name as Nombre, a.last_name as Apellido
 from actor a 
 order by apellido  asc
                        


 
 -- ----------------------------------------------------------------------------------------------------
 
 -- 40. Selecciona las primeras 5 películas de la tabla “film”
 
 
 select *
 from film f
 limit 5
 
 

 -- ----------------------------------------------------------------------------------------------------
 
 -- 41. Agrupa los actores por su nombre y cuenta cuántos actores tienen el mismo nombre. ¿Cuál es el nombre más repetido?
          
 
 select a.first_name , count(a.actor_id )
 from actor a 
 group by a.first_name 
 order by count(a.actor_id ) desc
 
 
 
 -- ----------------------------------------------------------------------------------------------------
 
 -- 42. Encuentra todos los alquileres y los nombres de los clientes que los realizaron.
 
 select r.rental_id, concat(c.first_name , ' ', c.last_name ) as nombre_cliente
 from rental r 
 left join customer c on r.customer_id = c.customer_id
 
 
 
 -- ----------------------------------------------------------------------------------------------------
 
 -- 43. Muestra todos los clientes y sus alquileres si existen, incluyendo aquellos que no tienen alquileres
 
 
 select c.customer_id , concat(c.first_name ,' ', c.last_name ) as nombre_cliente, count(r.rental_id )
 from customer c 
 right join rental r on c.customer_id = r.customer_id
 group by c.customer_id 
 order by count(r.rental_id ) asc
 
 
 
 
 -- ----------------------------------------------------------------------------------------------------
 
 -- 44. Realiza un CROSS JOIN entre las tablas film y category. ¿Aporta valor esta consulta? ¿Por qué? Deja después de la consulta la contestación
 
 
 select *
 from film f 
 cross join category c
 
           --- Esta consulta no aporta ningun valor, puesto que estoy regitrando cada pelicula, con todas las categorias disponibles. Esto no es significativo ya que cada pelicula tiene una categoria definida
 
 
 
 
 -- ----------------------------------------------------------------------------------------------------
 
 -- 45. Encuentra los actores que han participado en películas de la categoría 'Action'
 
 select a.actor_id , concat(a.first_name ,' ', a.last_name ) as nombre_actor, c.category_id , c."name" 
 from actor a 
 inner join film_actor fa on a.actor_id = fa.actor_id
 inner join film on fa.film_id = film.film_id
 inner join film_category fc on film.film_id = fc.film_id
 inner join category c on fc.category_id = c.category_id
 where c."name" = 'Action'
 
 
 
 
 -- ----------------------------------------------------------------------------------------------------
 
 -- 46. Encuentra todos los actores que no han participado en películas.
 
 select *
 from actor a 
 left join film_actor fa on a.actor_id = fa.actor_id
 where fa.film_id is null
                                                  --- Se ve que todos los actores han participado en peliculas.
 
 
 
 
 
 -- ----------------------------------------------------------------------------------------------------
 
 -- 47. Selecciona el nombre de los actores y la cantidad de películas en las que han participado
 
 
 select a.actor_id , concat(a.first_name ,' ', a.last_name ) as nombre_actor,
        count(fa.film_id )
 from actor a 
 left join film_actor fa on a.actor_id = fa.actor_id
 group by a.actor_id 
 order by count(fa.film_id ) desc	
 
 
 
 
 
 
 -- ----------------------------------------------------------------------------------------------------
 
 -- 48. Crea una vista llamada “actor_num_peliculas” que muestre los nombres de los actores y el número de películas en las que han participado
 
 
 create view actor_num_peliculas_total AS
 select a.actor_id , concat(a.first_name ,' ', a.last_name ) as nombre_actor,
        count(fa.film_id )
 from actor a 
 left join film_actor fa on a.actor_id = fa.actor_id
 group by a.actor_id 
                                        
 
 
 -- 49.  Calcula el número total de alquileres realizados por cada cliente
 
 select c.customer_id , concat(c.first_name ,' ', c.last_name ) as nombre_cliente,
        count(r.rental_id ) as cant_alquileres
 from customer c 
 left join rental r on c.customer_id = r.customer_id
 group by c.customer_id 
 order by cant_alquileres desc
 
 
 
 
 
 -- ----------------------------------------------------------------------------------------------------
 
 -- 50. Calcula la duración total de las películas en la categoría 'Action'.
 
 
 with duracion_categorias as (
                            select c."name" as categoria , SUM(f.length ) as duracion_total_peliculas
                             from film f 
                              inner join film_category fc on f.film_id = fc.film_id
                              inner join category c on fc.category_id = c.category_id
                              group by c."name" 
 )
 select *
 from duracion_categorias
 where categoria = 'Action'
 
 
 
 
 -- ----------------------------------------------------------------------------------------------------
 
 -- 51.  Crea una tabla temporal llamada “cliente_rentas_temporal” para almacenar el total de alquileres por cliente.
 
 
 with cliente_rentas_temporal as (
                                 select c.customer_id , concat(c.first_name , ' ', c.last_name ) as nombre_cliente, count(r.rental_id )
                                 from customer c 
                                 left join rental r on c.customer_id = r.customer_id
                                 group by c.customer_id 
)
select *
from cliente_rentas_temporal 





-- ----------------------------------------------------------------------------------------------------

-- 52. Crea una tabla temporal llamada “peliculas_alquiladas” que almacene las películas que han sido alquiladas al menos 10 veces.
                                 
with peliculas_alquiladas as ( 
                              select f.film_id , f.title , count(r.rental_id )
                              from film f 
                              left join inventory i on f.film_id = i.film_id
                              left join rental r on i.inventory_id = r.inventory_id
                              group by f.film_id
                              having count(r.rental_id ) > 10
                              order by count(r.rental_id ) desc 
)
select *
from peliculas_alquiladas





-- ----------------------------------------------------------------------------------------------------

-- 53.  Encuentra el título de las películas que han sido alquiladas por el cliente con el nombre ‘Tammy Sanders’ y que aún no se han devuelto. Ordena los resultados alfabéticamente por título de película
 
select film.film_id , title , concat(c.first_name ,' ', c.last_name ) as nombre_cliente,
        r.rental_date , r.return_date 
from film 
inner join inventory i on film.film_id = i.film_id
inner join rental r on i.inventory_id = r.inventory_id
inner join customer c on r.customer_id = c.customer_id
where c.first_name ='TAMMY' and c.last_name = 'SANDERS' and r.return_date is null 
order by title asc





-- ----------------------------------------------------------------------------------------------------

-- 54. Encuentra los nombres de los actores que han actuado en al menos una película que pertenece a la categoría ‘Sci-Fi’. Ordena los resultados alfabéticamente por apellido.



select a.actor_id , a.first_name as Nombre, a.last_name  as Apellido
from actor a 
inner join film_actor fa on a.actor_id = fa.actor_id
inner join film f on fa.film_id = f.film_id
inner join film_category fc on f.film_id = fc.film_id 
inner join category c on fc.category_id = c.category_id
where c."name" = 'Sci-Fi'
group by a.actor_id 
order by apellido asc




-- ----------------------------------------------------------------------------------------------------

-- 55. Encuentra el nombre y apellido de los actores que han actuado en películas que se alquilaron después de que la película ‘Spartacus Cheaper’ se alquilara por primera vez. Ordena los resultados alfabéticamente por apellido.


select a.actor_id ,a.first_name as Nombre_actor, a.last_name as Apellido_actor 
from rental r 
inner join inventory i on i.inventory_id = r.inventory_id 
inner join film on film.film_id = i.film_id 
inner join film_actor fa on fa.film_id = film.film_id 
inner join actor a on a.actor_id = a.actor_id 
where r.rental_date > (
                       select MIN(r.rental_date )
                       from rental r 
                       inner join inventory i on i.inventory_id = r.inventory_id 
                       inner join film on film.film_id = i.film_id
                       where film.title = 'SPARTACUS CHEAPER'                                            
                                                                       )
group by a.actor_id                                                                                                                           
order by a.last_name  asc 





-- ----------------------------------------------------------------------------------------------------

-- 56. Encuentra el nombre y apellido de los actores que no han actuado en ninguna película de la categoría ‘Music’

select a.actor_id , a.first_name as Nombre, a.last_name  as Apellido
from actor a 
inner join film_actor fa on a.actor_id = fa.actor_id
inner join film f on fa.film_id = f.film_id
inner join film_category fc on f.film_id = fc.film_id 
inner join category c on fc.category_id = c.category_id
where c."name" <> 'Music'
group by a.actor_id 
order by apellido asc




-- ----------------------------------------------------------------------------------------------------

-- 57. Encuentra el título de todas las películas que fueron alquiladas por más de 8 días.



  select film.film_id , title , r.rental_date , r.return_date , 
      (r.return_date - r.rental_date ) as tiempo_alquiler, date_part('day',r.return_date - r.rental_date ) as dias_alquiler
  from film
  inner join inventory i on film.film_id = i.film_id
  inner join rental r on i.inventory_id = r.inventory_id 
  where date_part('day',r.return_date - r.rental_date ) >= 8     
  
  
  
  
  -- ----------------------------------------------------------------------------------------------------
  
-- 58. Encuentra el título de todas las películas que son de la misma categoría que ‘Animation’

  
  select f.film_id , f.title , c.category_id , c."name" 
  from film f 
  inner join film_category fc on f.film_id = fc.film_id
  inner join category c on fc.category_id = c.category_id
  where c."name" = 'Animation'
  
  
  
  
  -- ----------------------------------------------------------------------------------------------------
  
  -- 59. Encuentra los nombres de las películas que tienen la misma duración que la película con el título ‘Dancing Fever’. Ordena los resultados alfabéticamente por título de película.
  
  select *
  from film f 
  where f.length = (
                    select f2.length 
                    from film f2
                    where f2.title = 'DANCING FEVER'
  )
  order by f.title asc
  


  
  
  
  -- ----------------------------------------------------------------------------------------------------
  
  -- 60. Encuentra los nombres de los clientes que han alquilado al menos 7 películas distintas. Ordena los resultados alfabéticamente por apellido
  
  
  select c.customer_id , c.first_name  as nombre_cliente, c.last_name  as apellido_cliente, count (distinct(i.film_id) )
  from customer c 
  inner join rental r on c.customer_id = r.customer_id
  inner join inventory i on r.inventory_id = i.inventory_id
  group by c.customer_id 
  having count (distinct(i.film_id) ) > 7
  order by c.last_name asc
  
  
  
  
  -- ----------------------------------------------------------------------------------------------------
  
  -- 61. Encuentra la cantidad total de películas alquiladas por categoría y muestra el nombre de la categoría junto con el recuento de alquileres
  
  
 select c."name" , count (r.rental_id )                                
 from rental r
 join inventory i on r.inventory_id = i.inventory_id
 join film f on i.film_id = f.film_id
 join film_category fc on f.film_id = fc.film_id
 join category c on fc.category_id = c.category_id
 group by "name" 
 
 
 
 
 -- ----------------------------------------------------------------------------------------------------
 
 -- 62. Encuentra el número de películas por categoría estrenadas en 2006.
 
 
 select c.category_id , c."name" , count (f.film_id ) as cantidad_peliculas
 from film f 
 inner join film_category fc on f.film_id = fc.film_id
 inner join category c  on fc.category_id = c.category_id
 where f.release_year = 2006
 group by c.category_id 
  
  
  
  
 -- ----------------------------------------------------------------------------------------------------
 
  -- 63. Obtén todas las combinaciones posibles de trabajadores con las tiendas que tenemos
 
 
 select *
 from staff s 
 cross join store s2 
 
 
 
 -- 64.  Encuentra la cantidad total de películas alquiladas por cada cliente y
muestra el ID del cliente, su nombre y apellido junto con la cantidad de
películas alquiladas.



select c.customer_id , c.first_name as Nombre_cliente, c.last_name as apellido_cliente, 
        count (i.film_id ) as cantidad_peliculas_alquiladas
from customer c 
inner join rental r on c.customer_id = r.customer_id
inner join inventory i on r.inventory_id = i.inventory_id
group by c.customer_id 
order by cantidad_peliculas_alquiladas desc


 
  
