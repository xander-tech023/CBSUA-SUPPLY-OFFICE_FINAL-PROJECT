DELIMITER //

DROP FUNCTION IF EXISTS fn_inventory_status//

CREATE FUNCTION fn_inventory_status(
  p_quantity_on_hand DECIMAL(12, 2),
  p_initial_quantity DECIMAL(12, 2),
  p_expiry_date DATE
)
RETURNS VARCHAR(20)
DETERMINISTIC
NO SQL
BEGIN
  DECLARE v_low_stock TINYINT DEFAULT 0;
  DECLARE v_expiring TINYINT DEFAULT 0;

  IF p_quantity_on_hand IS NULL THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'p_quantity_on_hand cannot be NULL';
  END IF;

  IF p_quantity_on_hand <= 0 THEN
    RETURN 'Out of stock';
  END IF;

  SET v_low_stock = p_initial_quantity > 0
    AND p_quantity_on_hand <= p_initial_quantity * 0.25;
  SET v_expiring = p_expiry_date IS NOT NULL
    AND DATEDIFF(p_expiry_date, CURRENT_DATE()) <= 45;

  IF v_expiring AND v_low_stock THEN
    RETURN 'Low expiring';
  ELSEIF v_expiring THEN
    RETURN 'Expiring soon';
  ELSEIF v_low_stock THEN
    RETURN 'Low stock';
  END IF;

  RETURN 'In stock';
END//

DELIMITER ;