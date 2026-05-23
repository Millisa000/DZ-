
INSERT INTO "Муз. жанры" ("id", "Жанр") VALUES 
(1, 'Pop'), (2, 'Rock'), (3, 'Rap');


INSERT INTO "Исполнители" ("id", "Имя") VALUES 
(1, 'Петя'), (2, 'Витя'), (3, 'Маша'), (4, 'Даша');


INSERT INTO "Альбомы" ("id", "Название") VALUES 
(1, 'Север'), (2, 'Запад'), (3, 'Юг');


INSERT INTO "Треки" ("id", "Название", "Длительность", "Альбом") VALUES 
(1, 'Весна', 3.05, 1),
(2, 'Лето', 2.50, 3),
(3, 'Зима', 3.00, 2),
(4, 'Осень', 2.10, 4), 
(5, 'День', 2.15, NULL), 
(6, 'Ночь', 3.50, NULL); 


INSERT INTO "Сборники" ("id", "Название", "Год") VALUES 
(1, 'Ветра', 2000), (2, 'Снега', 2020), (3, 'Дожди', 2018), (4, 'Года', 1990);





INSERT INTO "Жанр-Исп" ("id-Жанр", "id-Исп") VALUES 
(1, 3), (2, 2), (3, 4), (1, 1);


INSERT INTO "Исп-Альбом" ("id-Исп", "id-Альбом") VALUES 
(1, 2), (2, 2), (3, 3), (4, 1);


INSERT INTO "Сборник-Трек" ("id-Сбор", "id-Трек") VALUES 
(1, 2), (1, 1), 
(2, 3), (2, 6), 
(3, 4),         
(4, 5);         



 
--Задание 2 
SELECT "Название", "Длительность" 
FROM "Треки" 
ORDER BY "Длительность" DESC 
LIMIT 1;

SELECT "Название" 
FROM "Треки" 
WHERE "Длительность" >= 3.50;

SELECT "Название" 
FROM "Сборники" 
WHERE "Год" BETWEEN 2018 AND 2020;

SELECT "Имя" 
FROM "Исполнители" 
WHERE TRIM("Имя") NOT LIKE '% %';

SELECT "Название" 
FROM "Треки" 
WHERE "Название" ~* 'мой|my';


--Задание 3
SELECT j."Жанр", COUNT(ji."id-Исп") AS "Количество исполнителей"
FROM "Муз. жанры" j
LEFT JOIN "Жанр-Исп" ji ON j."id" = ji."id-Жанр"
GROUP BY j."id", j."Жанр";

SELECT COUNT(t."id") AS "Количество треков"
FROM "Треки" t
JOIN "Альбомы" a ON t."Альбом" = a."id"
WHERE a."Год" BETWEEN 2019 AND 2020;

SELECT a."Название" AS "Альбом", ROUND(AVG(t."Длительность"), 2) AS "Средняя длительность"
FROM "Альбомы" a
JOIN "Треки" t ON a."id" = t."Альбом"
GROUP BY a."id", a."Название";

SELECT i."Имя"
FROM "Исполнители" i
WHERE i."id" NOT IN (
    SELECT ia."id-Исп"
    FROM "Исп-Альбом" ia
    JOIN "Альбомы" a ON ia."id-Альбом" = a."id"
    WHERE a."Год" = 2020
);

SELECT DISTINCT s."Название" AS "Сборники с участием исполнителя"
FROM "Сборники" s
JOIN "Сборник-Трек" st ON s."id" = st."id-Сбор"
JOIN "Треки" t ON st."id-Трек" = t."id"
JOIN "Исп-Альбом" ia ON t."Альбом" = ia."id-Альбом"
JOIN "Исполнители" i ON ia."id-Исп" = i."id"
WHERE i."Имя" = 'Витя';
