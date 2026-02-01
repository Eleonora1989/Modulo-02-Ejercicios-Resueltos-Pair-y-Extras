-- PAIR modulo-2-leccion-10-JOINS II


use northwind;

/*
Empleadas que sean de la misma ciudad:
Desde recursos humanos nos piden realizar una consulta que muestre por pantalla los datos de todas las empleadas y sus supervisoras. 
Concretamente nos piden: la ubicación, nombre, y apellido tanto de las empleadas como de las jefas. Investiga el resultado, ¿sabes decir quién es el director?
*/

SELECT 
    e1.City AS City,
    e1.FirstName AS Nombre_empleado,
    e1.LastName AS Apellido_empleado,
    e2.City AS City,
    e2.FirstName AS NombreJefe,
    e2.LastName AS ApellidoJefe
FROM 
    employees e1
LEFT JOIN 
    employees e2 ON e1.ReportsTo = e2.EmployeeID;

/*
El equipo de marketing necesita una lista con todas las categorías de productos, incluso si no tienen productos asociados. Queremos obtener el nombre de la 
categoría y el nombre de los productos dentro de cada categoría. Podriamos usar un RIGTH JOIN con 'categories'?, usemos tambien la tabla 'products'.*/

SELECT c.CategoryName, p.ProductName
FROM Products p
RIGHT JOIN Categories c ON p.CategoryID = c.CategoryID;


/*Desde el equipo de ventas nos piden obtener una lista de todos los pedidos junto con los datos de las empresas clientes. Sin embargo, hay algunos pedidos 
que pueden no tener un cliente asignado. Necesitamos asegurarnos de incluir todos los pedidos, incluso si no tienen cliente registrado.*/

SELECT o.OrderID, o.OrderDate, c.CustomerID, c.CompanyName
FROM Orders o
LEFT JOIN Customers c ON o.CustomerID = c.CustomerID;


/*El equipo de Recursos Humanos quiere saber qué empleadas han gestionado pedidos y cuáles no. Queremos obtener una lista con todas las empleadas y, 
si han gestionado pedidos, mostrar los detalles del pedido.*/


SELECT e.EmployeeID, e.FirstName, e.LastName, o.OrderID, o.OrderDate
FROM Employees e
LEFT JOIN Orders o ON e.EmployeeID = o.EmployeeID;

/*Desde el área de logística nos piden una lista de todos los transportistas (shippers) y los pedidos que han enviado. Queremos asegurarnos de 
incluir todos los transportistas, incluso si no han enviado pedidos.*/

SELECT s.ShipperID, s.CompanyName, o.OrderID, o.OrderDate
FROM Orders o
RIGHT JOIN Shippers s ON o.ShipVia = s.ShipperID;




