USE LittleLemonDB;

-- 1. Éléments du menu
INSERT INTO MenuItems (
    MenuItemID, CourseName, Cuisine, StarterName, CourseDishName, DrinkName, DessertName
) VALUES
    (1, 'Main Course', 'Mediterranean', 'Greek Salad', 'Grilled Seabass', 'Lemon Mint Soda', 'Baklava'),
    (2, 'Starter', 'Italian', 'Bruschetta', 'Caprese Platter', 'Sparkling Water', 'Tiramisu'),
    (3, 'Dessert', 'French', 'Onion Soup', 'Duck Confit', 'Espresso', 'Creme Brulee'),
    (4, 'Drink', 'Mediterranean', 'Hummus Dip', 'Lamb Kofta', 'Fresh Lemonade', 'Pistachio Cake');

-- 2. Personnel
INSERT INTO Staff (StaffID, FullName, Role, Salary) VALUES
    (1, 'Amina Kone', 'Manager', 4200.00),
    (2, 'Lucas Moreau', 'Waiter', 2100.00),
    (3, 'Sofia Benali', 'Chef', 3600.00);

-- 3. Clients
INSERT INTO CustomerDetails (CustomerID, FullName, Email, ContactNumber) VALUES
    (1, 'Moussa Diarrassouba', 'moussa.d@example.com', '+2250700000101'),
    (2, 'Claire Dupont', 'claire.dupont@example.com', '+33600000102'),
    (3, 'Youssef El Amrani', 'youssef.ea@example.com', '+212600000103'),
    (4, 'Elena Rossi', 'elena.rossi@example.com', '+393000000104');

-- 4. Menus
INSERT INTO Menus (MenuID, MenuName, Price, MenuItems_MenuItemID) VALUES
    (1, 'Mediterranean Feast', 65.00, 1),
    (2, 'Italian Tasting', 55.00, 2),
    (3, 'Bistro Signature', 85.00, 3),
    (4, 'Citrus Refresh', 35.00, 4);

-- 5. Réservations
INSERT INTO Bookings (BookingID, BookingDate, TableNumber, Staff_StaffID, CustomerDetails_CustomerID) VALUES
    (1, '2026-12-20', 5, 2, 1),
    (2, '2026-12-20', 8, 2, 2),
    (3, '2026-12-21', 12, 1, 3),
    (4, '2026-12-21', 3, 2, 4);

-- 6. Commandes (inclut Quantity > 2 et TotalCost > 150 pour tester les tâches 1 à 3)
INSERT INTO Orders (
    OrderID, OrderDate, Quantity, TotalCost, Menus_MenuID, CustomerDetails_CustomerID, Bookings_BookingID
) VALUES
    (1, '2026-12-20', 3, 195.00, 1, 1, 1),
    (2, '2026-12-20', 4, 220.00, 2, 2, 2),
    (3, '2026-12-21', 2, 170.00, 3, 3, 3),
    (4, '2026-12-21', 1, 35.00,  4, 4, 4);

-- 7. Statut de livraison
INSERT INTO OrderDeliveryStatus (DeliveryID, DeliveryDate, DeliveryStatus, Orders_OrderID) VALUES
    (1, '2026-12-20 19:45:00', 'Delivered', 1),
    (2, '2026-12-20 20:15:00', 'Delivered', 2),
    (3, '2026-12-21 13:10:00', 'Preparing', 3),
    (4, '2026-12-21 13:30:00', 'On the way', 4);