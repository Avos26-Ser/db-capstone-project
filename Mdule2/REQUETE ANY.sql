USE LittleLemonDB;

SELECT MenuName
FROM Menus
WHERE MenuID = ANY (
    SELECT Menus_MenuID
    FROM Orders
    WHERE Quantity > 2
);