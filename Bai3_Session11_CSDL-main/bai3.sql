/*
PHẦN 1: XÁC ĐỊNH INPUT / OUTPUT
nput (đầu vào)
p_total_cost → Tổng chi phí (DECIMAL)
p_patient_type → Diện bệnh nhân (VARCHAR: 'BHYT', 'VIP', 'THUONG')
 Output (đầu ra)
p_final_amount → Số tiền phải thu (DECIMAL) → OUT
p_message → Thông báo (VARCHAR) → OUT

 Vì vừa nhận dữ liệu vừa trả kết quả
→ dùng IN + OUT parameters
*/
-- PHẦN 2: GIẢI PHÁP & CÁC BƯỚC
/*
Logic xử lý
Nếu total_cost < 0
→ trả 0
→ message: "Lỗi: Chi phí không hợp lệ"
Nếu hợp lệ:
'BHYT' → trả 20%
'VIP' → giảm 10%
'THUONG' → giữ nguyên
Trả message:
"Đã tính toán xong"
*/
-- PHẦN 3: TRIỂN KHAI MÃ NGUỒN
-- 1. Xóa procedure cũ
DROP PROCEDURE IF EXISTS CalculateFinalBill;
-- Tạo procedure mới
DELIMITER $$

CREATE PROCEDURE CalculateFinalBill(
    IN p_total_cost DECIMAL(18,2),
    IN p_patient_type VARCHAR(20),
    OUT p_final_amount DECIMAL(18,2),
    OUT p_message VARCHAR(255)
)
BEGIN

    -- Case lỗi: chi phí âm
    IF p_total_cost < 0 THEN
        SET p_final_amount = 0;
        SET p_message = 'Lỗi: Chi phí không hợp lệ';

    ELSE
        -- Tính theo diện bệnh nhân
        IF p_patient_type = 'BHYT' THEN
            SET p_final_amount = p_total_cost * 0.2;

        ELSEIF p_patient_type = 'VIP' THEN
            SET p_final_amount = p_total_cost * 0.9;

        ELSEIF p_patient_type = 'THUONG' THEN
            SET p_final_amount = p_total_cost;

        ELSE
            -- Trường hợp nhập sai loại
            SET p_final_amount = p_total_cost;
        END IF;

        SET p_message = 'Đã tính toán xong';
    END IF;

END $$

DELIMITER ;

