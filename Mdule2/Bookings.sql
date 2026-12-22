USE littlelemondb;

UPDATE Bookings
SET BookingDate = '2022-10-10', TableNumber = 5, Staff_StaffID = 1, CustomerDetails_CustomerID = 1
WHERE BookingID = 1;

INSERT INTO Bookings (
    BookingID, BookingDate, TableNumber, Staff_StaffID, CustomerDetails_CustomerID
) VALUES
    (2, '2022-11-12', 3, 1, 3),
    (3, '2022-10-11', 2, 1, 2),
    (4, '2022-10-13', 2, 1, 1)
ON DUPLICATE KEY UPDATE
    BookingDate = VALUES(BookingDate),
    TableNumber = VALUES(TableNumber),
    Staff_StaffID = VALUES(Staff_StaffID),
    CustomerDetails_CustomerID = VALUES(CustomerDetails_CustomerID);

SELECT * FROM Bookings;