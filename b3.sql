/*
IF min_trust_score < 0 THEN
    min_trust_score = 0
END IF

IF min_trust_score > 100 THEN
    min_trust_score = 100
END IF
*/
SELECT driver_id, driver_name, trust_score, distance_km
FROM Drivers
WHERE status = 'AVAILABLE'
-- Lỗi nguy hiểm: min_trust_score âm → lọc sai toàn bộ 
  AND trust_score >= ? 
  -- ? : giá trị đã validate từ backend
ORDER BY distance_km ASC, trust_score DESC;