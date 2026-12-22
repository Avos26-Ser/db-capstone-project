USE littlelemondb;

DROP PROCEDURE IF EXISTS AddBooking;

DELIMITER //
CREATE PROCEDURE AddBooking(
    IN booking_id INT,
    IN customer_id INT,
    IN booking_date DATE,
    IN table_number INT
)
BEGIN
    INSERT INTO Bookings (
        BookingID,
        BookingDate,
        TableNumber,
        Staff_StaffID,
        CustomerDetails_CustomerID
    )
    VALUES (
        booking_id,
        booking_date,
        table_number,
        1,
        customer_id
    );

    SELECT 'New booking added' AS Confirmation;
END //
DELIMITER ;

-- Exemple de test (utilisez un BookingID libre et un CustomerID existant)
CALL AddBooking(9, 1, '2022-12-30', 4);