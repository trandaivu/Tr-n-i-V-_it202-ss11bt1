CREATE DATABASE ss11bt1;
USE ss11bt1;

CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100),
    appointment_date DATETIME,
    status VARCHAR(50)
);

INSERT INTO Appointments (patient_name, appointment_date, status) VALUES
('Nguyen Van A', '2026-05-01 08:00:00', 'Completed'),
('Tran Thi B', '2026-05-07 09:00:00', 'Scheduled'),
('Le Van C', '2026-05-08 10:00:00', 'Pending');


DELIMITER //

-- CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
-- BEGIN
 --    UPDATE Appointments
   --  SET status = 'Cancelled'
 --    WHERE appointment_id = p_appointment_id;
-- END //

-- DELIMITER ;

-- CALL CancelAppointment(1);

-- SELECT * FROM Appointments;

-- Giải thích lỗi 
 -- Procedure không kiểm tra trạng thái hiện tại
-- Nên lịch đã "Completed" vẫn bị hủy
-- Gây sai lệch dữ liệu nghiệp vụ
-- sửa lại 


DELIMITER //

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN

    UPDATE Appointments
    SET status = 'Cancelled'
    WHERE appointment_id = p_appointment_id
      AND status <> 'Completed';

END //

DELIMITER ;

CALL CancelAppointment(2);