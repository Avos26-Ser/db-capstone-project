USE littlelemondb;

DROP PROCEDURE IF EXISTS CheckBooking;

DELIMITER //
CREATE PROCEDURE CheckBooking(IN booking_date DATE, IN table_number INT)
BEGIN
    DECLARE booked_status VARCHAR(100);

    IF EXISTS (
        SELECT 1
        FROM Bookings
        WHERE BookingDate = booking_date
          AND TableNumber = table_number
    ) THEN
        SET booked_status = CONCAT('Table ', table_number, ' is already booked');
    ELSE
        SET booked_status = CONCAT('Table ', table_number, ' is available');
    END IF;

    SELECT booked_status AS "Booking status";
END //
DELIMITER ;

CALL CheckBooking('2022-10-10', 5);