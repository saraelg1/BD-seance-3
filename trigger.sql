delimiter //
CREATE TRIGGER stock_insert
BEFORE INSERT ON produits FOR EACH ROW
BEGIN
    IF NEW.stock<0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Stock négatif interdit';
    end if;
END //

delimiter