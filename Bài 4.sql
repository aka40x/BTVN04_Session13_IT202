USE rikkeiclinicdb;

-- LÀM PHẦN NGOẠI LỆ 1 

DELIMITER //

CREATE TRIGGER trg_CheckDoctorSchedule_Insert
	BEFORE INSERT ON appointments
    FOR EACH ROW
BEGIN
	DECLARE v_Count INT DEFAULT 0;
    
    SELECT COUNT(*) INTO v_Count
    FROM appointments
    WHERE doctor_id = NEW.doctor_id
		AND appointment_date = NEW.appointment_date
        AND status <> 'Cancelled';
	IF v_Count > 0 THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT  = 'Lỗi: Bác sĩ đã có lịch hẹn vào khung giờ này';
	END IF;
END //
DELIMITER ;

DROP TRIGGER IF EXISTS trg_CheckDoctorSchedule_Insert;

-- KIỂM TRA SAU KHI CẬP NHẬT
DELIMITER //
CREATE TRIGGER trg_CheckDoctorSchedule_Update
	BEFORE UPDATE ON appointments
    FOR EACH ROW
BEGIN 
	DECLARE v_Count INT DEFAULT 0;
	
    SELECT COUNT(*) INTO v_Count
    FROM appointments
    WHERE doctor_id = NEW.doctor_id
		AND appointment_date = NEW.appointment_date
		AND appointment_id <> NEW.appointment_id
        AND status <> 'Cancelled';
        
	IF v_Count > 0 THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Lỗi: Bác sĩ đã có lịch hẹn vào khung giờ này';
	END IF;
END //
DELIMITER ;

DROP TRIGGER IF EXISTS trg_CheckDoctorSchedule_Update;

INSERT INTO appointments
VALUES
	 (108, 3, 102, '2026-05-02 12:00:00', 'Pending');

INSERT INTO appointments
VALUES
	(111, 1, 101, '2026-06-10 08:30:00', 'Pending');
    
INSERT INTO appointments
VALUES
	(111, 3, 101, '2026-05-10 09:00:00', 'Pending');
    
DELETE FROM appointments;


UPDATE appointments
SET status = 'Completed'
WHERE appointment_id = 106;