DELIMITER //

	CREATE TRIGGER PreventPastAppointments
	BEFORE UPDATE ON Appointments
	FOR EACH ROW
	BEGIN
		IF OLD.appointment_date < NOW() THEN
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'LỖI: KHÔNG THỂ ĐẶT LỊCH KHÁM VÀO THỜI ĐIỂM TRONG QUÁ KHỨ!';
		END IF;
	END //

DELIMITER ;

/* CÂU LỆNH TÁI HIỆN LỖI */
UPDATE Appointments
SET appointment_date = '2025-01-15 09:00:00'
WHERE appointment_id = 104;

/* CÂU LỆNH XÓA TRIGGER */
DROP TRIGGER IF EXISTS PreventPastAppointments;

DELIMITER //

CREATE TRIGGER PreventPastAppointments
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    -- Kiểm tra ngày mới, không phải ngày cũ
    IF NEW.appointment_date < NOW() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'LỖI: KHÔNG THỂ ĐẶT LỊCH KHÁM VÀO THỜI ĐIỂM TRONG QUÁ KHỨ!';
    END IF;
END //

DELIMITER ;


