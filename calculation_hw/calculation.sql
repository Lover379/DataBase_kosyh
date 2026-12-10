-- УПРАЖНЕНИЕ 1
-- Таблица clients

-- 1а. Общее количество клиентов
SELECT COUNT(*) AS total_clients
FROM clients;

-- 1б. Количество клиентов, родившихся до 1990 года
SELECT COUNT(*) AS clients_before_1990
FROM clients
WHERE YEAR(dbirth) < 1990;

-- 1в. Количество клиентов с именами Thomas, Barbara и Willie
SELECT name, COUNT(*) AS total
FROM clients
WHERE name IN ('Thomas', 'Barbara', 'Willie')
GROUP BY name;


-- 2а. Количество клиентов по каждому году рождения
SELECT YEAR(dbirth) AS birth_year, COUNT(*) AS total
FROM clients
GROUP BY YEAR(dbirth)
ORDER BY birth_year;

-- 2б. Количество клиентов по году рождения и полу
SELECT
    YEAR(dbirth) AS birth_year,
    gender,
    COUNT(*) AS total
FROM clients
GROUP BY YEAR(dbirth), gender
ORDER BY birth_year, gender;


-- 3. Количество клиентов по месяцам рождения
SELECT
    MONTH(dbirth) AS birth_month,
    COUNT(*) AS total
FROM clients
GROUP BY MONTH(dbirth)
ORDER BY birth_month;


-- 4. Средний, минимальный и максимальный возраст
SELECT
    ROUND(AVG(TIMESTAMPDIFF(YEAR, dbirth, CURDATE())), 2) AS average_age,
    MIN(TIMESTAMPDIFF(YEAR, dbirth, CURDATE())) AS min_age,
    MAX(TIMESTAMPDIFF(YEAR, dbirth, CURDATE())) AS max_age
FROM clients;


-- 5. Уникальные имена по десятилетиям

-- 1960–1969
SELECT DISTINCT name
FROM clients
WHERE YEAR(dbirth) BETWEEN 1960 AND 1969
ORDER BY name;

-- 1970–1979
SELECT DISTINCT name
FROM clients
WHERE YEAR(dbirth) BETWEEN 1970 AND 1979
ORDER BY name;

-- 1980–1989
SELECT DISTINCT name
FROM clients
WHERE YEAR(dbirth) BETWEEN 1980 AND 1989
ORDER BY name;

-- 1990–1999
SELECT DISTINCT name
FROM clients
WHERE YEAR(dbirth) BETWEEN 1990 AND 1999
ORDER BY name;


-- 6. Количество мужчин и женщин по десятилетиям
SELECT
    FLOOR(YEAR(dbirth) / 10) * 10 AS birth_decade,
    SUM(gender = 'M') AS men,
    SUM(gender = 'F') AS women
FROM clients
WHERE YEAR(dbirth) BETWEEN 1940 AND 1979
GROUP BY birth_decade
ORDER BY birth_decade;


-- УПРАЖНЕНИЕ 2
-- Таблица stats из дампа stats.sql

-- 2. Сумма хитов и загрузок

-- 2а. По каждому дню
SELECT
    date,
    SUM(hits) AS total_hits,
    SUM(loads) AS total_loads
FROM stats
GROUP BY date
ORDER BY date;

-- 2б. По каждой стране
SELECT
    country,
    SUM(hits) AS total_hits,
    SUM(loads) AS total_loads
FROM stats
GROUP BY country
ORDER BY country;

-- 2в. По каждому дню и стране
SELECT
    date,
    country,
    SUM(hits) AS total_hits,
    SUM(loads) AS total_loads
FROM stats
GROUP BY date, country
ORDER BY date, country;


-- 3. Среднее значение хитов

-- 3а. По дням
SELECT date, AVG(hits) AS average_hits
FROM stats
GROUP BY date
ORDER BY date;

-- 3б. По странам
SELECT country, AVG(hits) AS average_hits
FROM stats
GROUP BY country
ORDER BY country;


-- 4. Среднее значение загрузок

-- 4а. По дням
SELECT date, AVG(loads) AS average_loads
FROM stats
GROUP BY date
ORDER BY date;

-- 4б. По странам
SELECT country, AVG(loads) AS average_loads
FROM stats
GROUP BY country
ORDER BY country;


-- 5. Максимальное и минимальное количество загрузок

-- 5а. По дням
SELECT
    date,
    MAX(loads) AS max_loads,
    MIN(loads) AS min_loads
FROM stats
GROUP BY date
ORDER BY date;

-- 5б. По странам
SELECT
    country,
    MAX(loads) AS max_loads,
    MIN(loads) AS min_loads
FROM stats
GROUP BY country
ORDER BY country;


-- 6. Конверсия по каждому дню
SELECT
    date,
    SUM(hits) AS total_hits,
    SUM(loads) AS total_loads,
    ROUND(SUM(hits) / NULLIF(SUM(loads), 0) * 100, 2) AS conversion_percent
FROM stats
GROUP BY date
ORDER BY date;


-- 7. День с максимальной конверсией
SELECT
    date,
    ROUND(SUM(hits) / NULLIF(SUM(loads), 0) * 100, 2) AS conversion_percent
FROM stats
GROUP BY date
ORDER BY conversion_percent DESC
LIMIT 1;


-- 8. Топ-5 стран по конверсии
SELECT
    country,
    ROUND(SUM(hits) / NULLIF(SUM(loads), 0) * 100, 2) AS conversion_percent
FROM stats
GROUP BY country
ORDER BY conversion_percent DESC
LIMIT 5;
