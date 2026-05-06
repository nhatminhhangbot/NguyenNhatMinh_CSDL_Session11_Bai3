DROP PROCEDURE IF EXISTS HospitalDischargeCosts;
DELIMITER //
	CREATE PROCEDURE HospitalDischargeCosts (
		IN p_total_cost DECIMAL(18, 2), 
        IN p_patient_type VARCHAR(20), 
		OUT p_pay_amount DECIMAL(18, 2), 
        OUT p_status_message VARCHAR(255)
	)
	BEGIN
		IF p_total_cost < 0 THEN
			SET p_pay_amount = 0;
			SET p_status_message = 'Lỗi: Chi phí không hợp lệ';
		ELSE
			IF p_patient_type = 'BHYT' THEN
				SET p_pay_amount = p_total_cost * 0.2;
			ELSEIF p_patient_type = 'VIP' THEN
				SET p_pay_amount = p_total_cost * 0.9;
			ELSE
				SET p_pay_amount = p_total_cost;
			END IF;
            
            IF p_status_message IS NULL THEN
				SET p_status_message = 'Đã tính toán xong';
			END IF;
		END IF;
    END
// DELIMITER ;