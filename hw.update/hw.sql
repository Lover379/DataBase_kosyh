USE clients;

SELECT * FROM clients
WHERE id = 782
LIMIT 1;

UPDATE clients
SET dbirth = '1930-10-21'
WHERE id = 782
LIMIT 1;

SELECT * FROM clients
WHERE id = 297
LIMIT 1;

UPDATE clients
SET dbirth = '1934-04-12'
WHERE id = 297
LIMIT 1;

SELECT * FROM clients
WHERE id = 240
LIMIT 1;

UPDATE clients
SET dbirth = '1975-08-01'
WHERE id = 240
LIMIT 1;

SELECT * FROM clients
WHERE id = 306
LIMIT 1;

UPDATE clients
SET dbirth = '1959-09-22'
WHERE id = 306
LIMIT 1;

SELECT COUNT(*) AS clients_before_1933
FROM clients
WHERE dbirth < '1933-01-01';

UPDATE clients
SET phone = NULL
WHERE dbirth < '1933-01-01'
LIMIT 13;

SELECT * FROM clients
WHERE id = 570
LIMIT 1;

UPDATE clients
SET name = 'Johanna',
    gender = 'F'
WHERE id = 570
LIMIT 1;

SELECT * FROM clients
WHERE id = 673
LIMIT 1;

UPDATE clients
SET phone = '89990000101'
WHERE id = 673
LIMIT 1;

SELECT * FROM clients
WHERE id = 447
LIMIT 1;

UPDATE clients
SET phone = '89990000102'
WHERE id = 447
LIMIT 1;

SELECT * FROM clients
WHERE id = 293
LIMIT 1;

UPDATE clients
SET phone = '89990000103'
WHERE id = 293
LIMIT 1;

SELECT * FROM clients
WHERE id IN (215, 340, 449, 470, 607);

DELETE FROM clients
WHERE id IN (215, 340, 449, 470, 607)
LIMIT 5;

SELECT *
FROM clients
WHERE gender = 'M'
  AND (
    dbirth BETWEEN '1941-01-01' AND '1941-04-30'
    OR dbirth BETWEEN '1972-09-10' AND '1972-09-15'
  );

DELETE FROM clients
WHERE gender = 'M'
  AND (
    dbirth BETWEEN '1941-01-01' AND '1941-04-30'
    OR dbirth BETWEEN '1972-09-10' AND '1972-09-15'
  )
LIMIT 2;

SELECT *
FROM clients
ORDER BY id;

SELECT COUNT(*) AS total_clients
FROM clients;