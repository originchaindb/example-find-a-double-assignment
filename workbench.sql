-- Find a double assignment
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.stays (id TEXT PRIMARY KEY, room TEXT, guest TEXT);

INSERT INTO unishop.stays VALUES ('A', '201', 'Mina'), ('B', '202', 'Sol'), ('C', '201', 'Jin');

SELECT room, guest
FROM unishop.stays
ORDER BY room, guest;

SELECT room, COUNT(*) AS bookings
FROM unishop.stays
GROUP BY room HAVING COUNT(*) > 1;
