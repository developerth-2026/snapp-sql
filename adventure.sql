USE AdventureWorks2022
GO
SELECT * from Production.Product
SELECT * FROM HumanResources.Employee
SELECT*FROM Person.Person
SELECT *from Sales.Store


SELECT*from Production.Product
WHERE ListPrice>500
--------------------
select [name] as 'name mahsol',ListPrice AS 'bishtar az myangin'
FROM Production.Product
where ListPrice>(select AVG(ListPrice) FROM Production.Product)
---------------------
SELECT [name] AS 'items name' ,ListPrice as 'kamtar az myangin'
FROM Production.Product
WHERE ListPrice<(select AVG(ListPrice)FROM Production.Product)
--------------------
SELECT [name] as 'items name',ListPrice AS 'barabar ba myangin'
FROM Production.Product
WHERE ListPrice=(select AVG(ListPrice) FROM Production.Product)
--------------------------------------------------------------
SELECT * FROM Production.Product
WHERE ListPrice=(
    select MAX(ListPrice)
    FROM Production.Product
)
------------------------------------------
select [name], listprice
FROM Production.Product
WHERE ListPrice=(select MAX(ListPrice) from Production.Product)
---------------------------------------------------------------
