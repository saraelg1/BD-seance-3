CREATE INDEX client_id on commandes(client_id);
EXPLAIN SELECT * FROM commandes WHERE client_id=1;