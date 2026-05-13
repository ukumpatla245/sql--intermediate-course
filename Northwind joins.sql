
SELECT
od.Quantity,
od.UnitPrice,
od.Quantity,
od.UnitPrice * od.Quantity AS lineTotal,
o.orderdate,
c.companyName,
c.ContactName,
p.ProductName,
cat.CategoryName
FROM
[Order Details] od
LEFT JOIN Orders o ON od.OrderId = o.OrderId
LEFT JOIN Customers c ON o.CustomerId = c.CustomerId
LEFT JOIN Products p ON od.ProductID =p.ProductID
LEFT JOIN Categories cat ON p.CategoryID = cat.CategoryID

