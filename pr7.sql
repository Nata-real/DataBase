-- Задание 1 
SELECT * FROM READERS;

-- Задание 2
SELECT title, publish_year FROM books;

-- Задание 3 
SELECT title, publish_year FROM books WHERE publish_year BETWEEN 1801 AND 1900;

-- Задание 4 
SELECT title, publish_year FROM books WHERE publish_year >= 1917 AND publish_year <= 1991;

-- Задание 5
SELECT * FROM readers WHERE phone = '+7-900-765-43-21';

-- Задание 6 
SELECT * FROM readers WHERE full_name LIKE '%ов%';

-- Задание 7 
SELECT * FROM loans WHERE actual_return_date IS NULL;

-- Задание 8 
SELECT title, publish_year FROM books ORDER BY title ASC;

-- Задание 9
SELECT * FROM loans WHERE actual_return_date IS NULL ORDER BY planned_return_date ASC;

-- Задание 10 
SELECT title, publish_year FROM books ORDER BY publish_year DESC LIMIT 3;