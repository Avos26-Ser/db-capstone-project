USE LittleLemonDB;

SELECT
    c.CustomerID,
    c.FullName,
    o.OrderID,
    o.TotalCost AS Cost,
    m.MenuName,
    mi.CourseName,
    mi.Cuisine
FROM CustomerDetails AS c
INNER JOIN Orders AS o
    ON c.CustomerID = o.CustomerDetails_CustomerID
INNER JOIN Menus AS m
    ON o.Menus_MenuID = m.MenuID
INNER JOIN MenuItems AS mi
    ON m.MenuItems_MenuItemID = mi.MenuItemID
WHERE o.TotalCost > 150
ORDER BY o.TotalCost DESC;