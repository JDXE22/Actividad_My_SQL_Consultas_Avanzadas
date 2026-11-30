USE EmpresaDB;

-- 1. Calcular el salario promedio de todos los empleados.
SELECT AVG(Salario) AS salario_promedio FROM empleado;

-- 2. Obtener el salario más alto y el salario más bajo de la empresa.
SELECT MAX(Salario) AS salario_mas_alto, MIN(Salario) AS salario_mas_bajo FROM empleado;

--  3. Contar el número total de empleados registrados.
SELECT COUNT(*) AS numero_total_empleados FROM empleado;

-- 4. Calcular la suma de todos los salarios de la empresa.
SELECT SUM(Salario) AS total_salarios FROM empleado;

-- 5. Determinar la edad promedio de los empleados.
SELECT AVG(Edad) as edad_promedio FROM empleado;

-- 6. Determinar cuántos empleados tiene cada departamento.
SELECT DeptID, COUNT(DeptID) AS empleado_departamento FROM empleado GROUP BY DeptID;

-- 7. Calcular el salario promedio de cada departamento
SELECT AVG(Salario) AS salario_promedio_por_dept FROM empleado GROUP BY DeptID;

-- 8. Mostrar los departamentos cuya cantidad de empleados sea superior a 3.
SELECT DeptID, COUNT(DeptID) AS cantidad_empleados FROM empleado GROUP BY DeptID HAVING COUNT(DeptID) > 3;

-- 9. Mostrar los departamentos cuyo salario promedio sea superior a $4.000.000.
SELECT DeptID, AVG(Salario) AS salario_promedio FROM empleado GROUP BY DeptID HAVING AVG(Salario) > 4000000;

-- 10. Identificar el salario máximo registrado en cada departamento.
SELECT DeptID, MAX(Salario) AS salario_maximo FROM empleado GROUP BY DeptID HAVING MAX(Salario);

-- 11. Mostrar el nombre y apellido de cada empleado junto con el nombre de su departamento.
SELECT e.Nombre, e.Apellido, d.NombreDepto 
FROM empleado AS e
INNER JOIN departamento AS d
ON e.DeptID = d.DeptID;

-- 12. Consultar los empleados que pertenecen al departamento de Tecnología.
SELECT e.Nombre, e.Apellido, d.NombreDepto 
FROM empleado AS e
INNER JOIN departamento AS d
ON e.DeptID = d.DeptID
WHERE d.NombreDepto = 'Tecnologia';

-- 13. Mostrar el nombre de cada departamento y la cantidad de empleados asociados.
SELECT d.NombreDepto, COUNT(e.DeptID) AS cantidad_empleados
FROM empleado AS e
INNER JOIN departamento AS d
ON e.DeptID = d.DeptID
GROUP BY e.DeptID;

-- 14. Consultar los empleados que trabajan en departamentos ubicados en el edificio principal.
SELECT e.Nombre, e.Apellido, d.NombreDepto, d.Ubicacion
FROM empleado AS e
INNER JOIN departamento AS d
ON e.DeptID = d.DeptID
WHERE d.Ubicacion LIKE '%Principal';

/* 15. Mostrar el nombre del departamento, el nombre completo del empleado y su salario, ordenando los
resultados por departamento y salario de mayor a menor. */
SELECT d.NombreDepto, e.Nombre, e.Apellido, e.Salario
FROM empleado AS e
INNER JOIN departamento AS d
ON e.DeptID = d.DeptID
ORDER BY d.NombreDepto, e.Salario DESC;

-- 16. Consultar los empleados que tienen un salario superior al salario promedio de la empresa.
SELECT Nombre, Apellido, Salario 
FROM empleado 
WHERE Salario > (SELECT AVG(Salario) AS salario_promedio FROM empleado);

-- 17. Identificar los empleados que reciben el salario más alto de toda la empresa.
SELECT Nombre, Apellido, Salario 
FROM empleado 
WHERE Salario = (SELECT MAX(Salario) FROM empleado);

-- 18. Consultar los empleados cuyo salario sea superior al salario promedio de su respectivo departamento.
SELECT Nombre, Apellido, Salario 
FROM empleado AS e1
WHERE Salario > (SELECT AVG(Salario) FROM empleado AS e2 WHERE e1.DeptID = e2.DeptID)
;

-- 19. Identificar el departamento que tiene el mayor número de empleados.
SELECT DeptID, NombreDepto 
FROM departamento as d
WHERE d.DeptID = (
SELECT DeptID FROM empleado
GROUP BY DeptID
ORDER BY COUNT(*)
LIMIT 1
);

