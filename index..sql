CREATE INDEX idx_ville on clients(ville);
EXPLAIN SELECT * from clients where ville='Rabat';

