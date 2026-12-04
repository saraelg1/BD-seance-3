CREATE USER 'test'@'localhost' IDENTIFIED BY 'password';

GRANT select, UPDATE, DELETE on boutique.* TO 'test'@'localhost';

REVOKE DELETE on boutique.* from 'test'@'localhost';

SHOW GRANTS for 'test'@'localhost';