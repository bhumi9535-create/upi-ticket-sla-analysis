DROP TABLE IF EXISTS tickets;
CREATE TABLE tickets (id INT, issue TEXT, hours INT, resolved INT);
INSERT INTO tickets VALUES
(1,'Pending Debit Sync',18,1),(2,'Pending Debit Sync',22,0),
(3,'Pending Debit Sync',16,1),(4,'Pending Debit Sync',20,0),
(5,'Pending Debit Sync',14,1),(6,'Pending Debit Sync',24,0),
(7,'Wrong VPA',4,1),(8,'Wrong VPA',6,1),
(9,'Checkout Crash',10,1),(10,'Checkout Crash',12,0);

SELECT issue,
       COUNT(*) AS total_tickets,
       ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM tickets), 0) AS share_pct,
       ROUND(AVG(hours), 1) AS avg_hours,
       SUM(CASE WHEN resolved = 0 THEN 1 ELSE 0 END) AS still_open
FROM tickets
GROUP BY issue
ORDER BY total_tickets DESC;
