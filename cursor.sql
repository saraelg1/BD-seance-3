delimiter //
CREATE PROCEDURE bonjour_client()
BEGIN

    DECLARE v_nom VARCHAR(100);
    DECLARE fini BOOL DEFAULT FALSE;

    DECLARE c CURSOR FOR SELECT nom FROM clients;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET fini = TRUE;

    OPEN c;

        lecture: LOOP
            FETCH c INTO v_nom;
            IF fini THEN
                LEAVE lecture;
            END IF;
            SET v_nom = UPPER(v_nom);
            SELECT concat('Bonjour ',v_nom) as message;
        END LOOP;

    CLOSE c;

END //

Delimiter ; 