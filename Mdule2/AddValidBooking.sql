USE littlelemondb;

DROP PROCEDURE IF EXISTS AddValidBooking;

DELIMITER //
CREATE PROCEDURE AddValidBooking(IN booking_date DATE, IN table_number INT)
BEGIN
    DECLARE existing_count INT DEFAULT 0;

    START TRANSACTION;

    SELECT COUNT(*)
    INTO existing_count
    FROM Bookings
    WHERE BookingDate = booking_date
      AND TableNumber = table_number;

    IF existing_count > 0 THEN
        ROLLBACK;
        SELECT CONCAT('Table ', table_number, ' is already booked - booking cancelled') AS "Booking status";
    ELSE
        INSERT INTO Bookings (BookingDate, TableNumber, Staff_StaffID, CustomerDetails_CustomerID)
        VALUES (booking_date, table_number, 1, 1);

        COMMIT;
        SELECT CONCAT('Table ', table_number, ' booking confirmed') AS "Booking status";
    END IF;
END //
DELIMITER ;

-- Test d'annulation (table 5 déjà réservée le 2022-10-10)
CALL AddValidBooking('2022-10-10', 5);