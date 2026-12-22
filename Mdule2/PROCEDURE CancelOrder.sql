USE littlelemondb;

DELETE FROM OrderDeliveryStatus
WHERE Orders_OrderID = 4;

CALL CancelOrder(4);