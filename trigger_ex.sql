delimiter //
CREATE TRIGGER produit_insert
BEFORE INSERT on produits FOR EACH ROW
BEGIN
    IF new.prix<0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT= 'Prix négatif interdit';
    END IF;
END //

delimiter ;