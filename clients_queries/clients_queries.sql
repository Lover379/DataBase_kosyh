
-- 4. Поиск телефонных номеров разными способами

-- а) Номера начинаются на 586

-- Способ 1: LIKE
SELECT *
FROM clients
WHERE phone LIKE '586%';

-- Способ 2: LEFT
SELECT *
FROM clients
WHERE LEFT(phone, 3) = '586';

-- Способ 3: REGEXP
SELECT *
FROM clients
WHERE phone REGEXP '^586';


-- б) Номера содержат 657

-- Способ 1: LIKE
SELECT *
FROM clients
WHERE phone LIKE '%657%';

-- Способ 2: LOCATE
SELECT *
FROM clients
WHERE LOCATE('657', phone) > 0;

-- Способ 3: REGEXP
SELECT *
FROM clients
WHERE phone REGEXP '657';


-- в) Номера заканчиваются на 707

-- Способ 1: LIKE
SELECT *
FROM clients
WHERE phone LIKE '%707';

-- Способ 2: RIGHT
SELECT *
FROM clients
WHERE RIGHT(phone, 3) = '707';

-- Способ 3: REGEXP
SELECT *
FROM clients
WHERE phone REGEXP '707$';
