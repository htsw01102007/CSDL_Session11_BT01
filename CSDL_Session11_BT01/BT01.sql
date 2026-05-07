USE RikkeiClinicDB;

CALL CancelAppointment(105);

DROP PROCEDURE IF EXISTS CancelAppointment;

DELIMITER //
CREATE PROCEDURE CancelAppointment(IN p_Appointment_ID INT)
BEGIN
    UPDATE Appointments 
    SET Status = 'Cancelled'
    WHERE Appointment_ID = p_Appointment_ID 
      AND Status = 'Pending';
END //
DELIMITER ;

CALL CancelAppointment(105);