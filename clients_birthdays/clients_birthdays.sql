-- 1. Получение года рождения клиентов

SELECT
    id,
    name,
    lastname,
    EXTRACT(YEAR FROM dbirth) AS birth_year
FROM lab_clients.clients;


-- 2а. Возраст клиентов на текущую дату

SELECT
    id,
    name,
    lastname,
    TIMESTAMPDIFF(YEAR, dbirth, CURRENT_DATE()) AS full_age
FROM lab_clients.clients;


-- 2б. Возраст клиентов на последний день текущего года

SELECT
    id,
    name,
    lastname,
    YEAR(CURRENT_DATE()) - YEAR(dbirth) AS year_end_age
FROM lab_clients.clients;


-- 3. Возраст на указанные даты

SELECT
    id,
    name,
    lastname,
    TIMESTAMPDIFF(YEAR, dbirth, '1992-12-08') AS age_08_12_1992,
    TIMESTAMPDIFF(YEAR, dbirth, '2024-07-15') AS age_15_07_2024
FROM lab_clients.clients;


-- 4а. Дни рождения в течение ближайших 7 дней

SELECT
    id,
    name,
    lastname,
    dbirth,
    upcoming_birthday
FROM (
    SELECT
        id,
        name,
        lastname,
        dbirth,
        CASE
            WHEN DATE_ADD(
                dbirth,
                INTERVAL YEAR(CURRENT_DATE()) - YEAR(dbirth) YEAR
            ) < CURRENT_DATE()
            THEN DATE_ADD(
                dbirth,
                INTERVAL YEAR(CURRENT_DATE()) - YEAR(dbirth) + 1 YEAR
            )
            ELSE DATE_ADD(
                dbirth,
                INTERVAL YEAR(CURRENT_DATE()) - YEAR(dbirth) YEAR
            )
        END AS upcoming_birthday
    FROM lab_clients.clients
    WHERE dbirth IS NOT NULL
) AS client_dates
WHERE upcoming_birthday BETWEEN CURRENT_DATE()
    AND DATE_ADD(CURRENT_DATE(), INTERVAL 7 DAY)
ORDER BY upcoming_birthday;


-- 4б. Дни рождения в течение ближайших 14 дней

SELECT
    id,
    name,
    lastname,
    dbirth,
    upcoming_birthday
FROM (
    SELECT
        id,
        name,
        lastname,
        dbirth,
        CASE
            WHEN DATE_ADD(
                dbirth,
                INTERVAL YEAR(CURRENT_DATE()) - YEAR(dbirth) YEAR
            ) < CURRENT_DATE()
            THEN DATE_ADD(
                dbirth,
                INTERVAL YEAR(CURRENT_DATE()) - YEAR(dbirth) + 1 YEAR
            )
            ELSE DATE_ADD(
                dbirth,
                INTERVAL YEAR(CURRENT_DATE()) - YEAR(dbirth) YEAR
            )
        END AS upcoming_birthday
    FROM lab_clients.clients
    WHERE dbirth IS NOT NULL
) AS client_dates
WHERE upcoming_birthday BETWEEN CURRENT_DATE()
    AND DATE_ADD(CURRENT_DATE(), INTERVAL 14 DAY)
ORDER BY upcoming_birthday;


-- 4в. Дни рождения до окончания текущего месяца

SELECT
    id,
    name,
    lastname,
    dbirth,
    upcoming_birthday
FROM (
    SELECT
        id,
        name,
        lastname,
        dbirth,
        CASE
            WHEN DATE_ADD(
                dbirth,
                INTERVAL YEAR(CURRENT_DATE()) - YEAR(dbirth) YEAR
            ) < CURRENT_DATE()
            THEN DATE_ADD(
                dbirth,
                INTERVAL YEAR(CURRENT_DATE()) - YEAR(dbirth) + 1 YEAR
            )
            ELSE DATE_ADD(
                dbirth,
                INTERVAL YEAR(CURRENT_DATE()) - YEAR(dbirth) YEAR
            )
        END AS upcoming_birthday
    FROM lab_clients.clients
    WHERE dbirth IS NOT NULL
) AS client_dates
WHERE upcoming_birthday BETWEEN CURRENT_DATE()
    AND LAST_DAY(CURRENT_DATE())
ORDER BY upcoming_birthday;