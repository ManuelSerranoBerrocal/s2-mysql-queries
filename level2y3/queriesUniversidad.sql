-- 1. Devuelve un listado con el primer apellido, segundo apellido y el nombre de todos los alumnos. 
-- El listado estará ordenado alfabéticamente por primer apellido, segundo apellido y nombre.
select apellido1,
    apellido2,
    nombre
from persona
where tipo = 'alumno'
order by apellido1 asc,
    apellido2 asc,
    nombre asc;


-- 2. Devuelve el nombre y apellidos de los alumnos que no han registrado su número de teléfono.
select nombre,
    apellido1,
    apellido2
from persona
where tipo = 'alumno'
    and (
        telefono is null
        or telefono = ''
    );


-- 3. Devuelve el listado de los alumnos que nacieron en 1999.
select id,
    nombre,
    apellido1,
    apellido2,
    fecha_nacimiento
from persona
where tipo = 'alumno'
    and year(fecha_nacimiento) = 1999;


-- 4. Devuelve el listado de profesores que no han registrado su teléfono y cuyo NIF termina en K.
select nombre,
    apellido1,
    apellido2,
    nif
from persona
where tipo = 'profesor'
    and (
        telefono is null
        or telefono = ''
    )
    and nif like '%K';


-- 5. Devuelve las asignaturas que se imparten en el primer cuatrimestre del tercer curso del grado con id 7.
select id,
    nombre,
    cuatrimestre,
    curso,
    id_grado
from asignatura
where curso = 3
    and cuatrimestre = 1
    and id_grado = 7;


-- 6. Devuelve un listado de profesores junto con el nombre del departamento al que están vinculados. 
-- Columnas: primer apellido, segundo apellido, nombre, departamento. Ordenado alfabéticamente por apellidos y nombre.
select p.apellido1,
    p.apellido2,
    p.nombre,
    d.nombre as departamento
from persona p
    join profesor pr on p.id = pr.id_profesor
    join departamento d on pr.id_departamento = d.id
order by p.apellido1 asc,
    p.apellido2 asc,
    p.nombre asc;


-- 7. Devuelve el listado con el nombre de las asignaturas y el año de inicio y fin del curso escolar del alumno con NIF 26902806M.
select s.nombre,
    ce.anyo_inicio,
    ce.anyo_fin
from persona p
    join alumno_se_matricula_asignatura am on p.id = am.id_alumno
    join asignatura s on am.id_asignatura = s.id
    join curso_escolar ce on am.id_curso_escolar = ce.id
where p.nif = '26902806M';


-- 8. Devuelve los nombres de los departamentos que tienen profesores que imparten asignaturas del grado "Grado en Ingeniería Informática (Plan 2015)".
select distinct d.nombre
from departamento d
    join profesor pr on d.id = pr.id_departamento
    join asignatura a on pr.id_profesor = a.id_profesor
    join grado g on a.id_grado = g.id
where g.nombre = 'Grado en Ingeniería Informática (Plan 2015)';


-- 9. Devuelve todos los alumnos matriculados en alguna asignatura durante el curso escolar 2018/2019.
select distinct pe.nombre,
    pe.apellido1,
    pe.apellido2
from alumno_se_matricula_asignatura am
    join persona pe on am.id_alumno = pe.id
    join curso_escolar ce on am.id_curso_escolar = ce.id
where ce.anyo_inicio = 2018
    and ce.anyo_fin = 2019;


-- Resuelve las 6 siguientes consultas utilizando las cláusulas LEFT JOIN y RIGHT JOIN.
-- 10. Listado de todos los profesores y sus departamentos. También muestra profesores sin departamento.
-- Columnas: departamento, apellido1, apellido2, nombre. Orden alfabético por departamento, apellidos y nombre.
select d.nombre as departamento,
    p.apellido1,
    p.apellido2,
    p.nombre
from persona p
    left join profesor pr on p.id = pr.id_profesor
    left join departamento d on pr.id_departamento = d.id
where p.tipo = 'profesor'
order by d.nombre asc,
    p.apellido1 asc,
    p.apellido2 asc,
    p.nombre asc;


-- 11. Devuelve los profesores que no están asociados a ningún departamento.
select p.apellido1,
    p.apellido2,
    p.nombre
from persona p
    left join profesor pr on p.id = pr.id_profesor
where p.tipo = 'profesor'
    and pr.id_departamento is null;


-- 12. Devuelve los departamentos que no tienen profesores asociados.
select nombre
from departamento d
    left join profesor pr on d.id = pr.id_departamento
where pr.id_departamento is null;


-- 13. Devuelve los profesores que no imparten ninguna asignatura.
select p.apellido1,
    p.apellido2,
    p.nombre
from persona p
    join profesor pr on p.id = pr.id_profesor
    left join asignatura a on pr.id_profesor = a.id_profesor
where a.id_profesor is null;


-- 14. Devuelve las asignaturas que no tienen profesor asignado.
select id,
    nombre
from asignatura
where id_profesor is null;


-- 15. Devuelve los departamentos que no han impartido asignaturas en ningún curso escolar.
select distinct d.nombre
from departamento d
    left join profesor pr on d.id = pr.id_departamento
    left join asignatura a on pr.id_profesor = a.id_profesor
where a.id is null;


-- Consultas resumen:
-- 16. Número total de alumnos.
select count(*) as total
from persona
where tipo = 'alumno';


-- 17. Número de alumnos nacidos en 1999.
select count(*) as total
from persona
where tipo = 'alumno'
    and year(fecha_nacimiento) = 1999;


-- 18. Número de profesores por departamento (solo departamentos con profesores asociados), ordenado de mayor a menor.
select d.nombre as departamento,
    count(*) as total
from profesor pr
    join departamento d on pr.id_departamento = d.id
group by d.id
order by total desc;


-- 19. Número de profesores por departamento (incluye departamentos sin profesores asociados).
select d.nombre as departamento,
    count(pr.id_profesor) as total
from departamento d
    left join profesor pr on pr.id_departamento = d.id
group by d.id;


-- 20. Nombre de todos los grados y número de asignaturas que tiene cada uno. Incluye grados sin asignaturas, ordenado de mayor a menor.
select g.nombre as grado,
    count(a.id) as total
from grado g
    left join asignatura a on a.id_grado = g.id
group by g.id
order by total desc;


-- 21. Nombre de los grados con más de 40 asignaturas.
select g.nombre as grado,
    count(a.id) as total
from grado g
    left join asignatura a on a.id_grado = g.id
group by g.id
having count(a.id) > 40;


-- 22. Nombre de los grados y suma de créditos por tipo de asignatura.
select g.nombre as grado,
    a.tipo,
    sum(a.creditos) as total_creditos
from grado g
    left join asignatura a on a.id_grado = g.id
group by g.id,
    a.tipo;


-- 23. Número de alumnos matriculados en cada curso escolar.
select ce.anyo_inicio,
    count(distinct am.id_alumno) as total
from curso_escolar ce
    left join alumno_se_matricula_asignatura am on am.id_curso_escolar = ce.id
group by ce.id;


-- 24. Número de asignaturas impartidas por cada profesor. Incluye profesores sin asignaturas.
select p.id,
    p.nombre,
    p.apellido1,
    p.apellido2,
    count(a.id) as total
from persona p
    join profesor pr on p.id = pr.id_profesor
    left join asignatura a on pr.id_profesor = a.id_profesor
group by p.id
order by total desc;


-- 25. Datos del alumno más joven.
select *
from persona
where tipo = 'alumno'
order by fecha_nacimiento desc
limit 1;


-- 26. Profesores con departamento pero sin asignaturas asignadas.
select p.apellido1,
    p.apellido2,
    p.nombre
from persona p
    join profesor pr on p.id = pr.id_profesor
    left join asignatura a on pr.id_profesor = a.id_profesor
where pr.id_departamento is not null
    and a.id_profesor is null;