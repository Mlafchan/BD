-- ЗАДАНИЕ 1
-- Начинаем транзакцию
BEGIN;
-- Уменьшаем количество ноутбуков на 5
UPDATE products
SET quantity = quantity - 5
WHERE name = 'Ноутбук';
-- Записываем операцию в историю
INSERT INTO order_history (product_id, quantity_changed, notes)
VALUES (1, -5, 'Продажа 5 ноутбуков');
-- Сохраняем изменения
COMMIT;
-- Проверяем остаток товаров и историю
SELECT * FROM products;
SELECT * FROM order_history;

-- ЗАДАНИЕ 2
-- Начинаем транзакцию
BEGIN;
-- Добавляем запись об ошибочной продаже
INSERT INTO order_history (product_id, quantity_changed, notes)
VALUES (2, -100, 'Попытка продать 100 смартфонов');
-- Пытаемся уменьшить количество смартфонов на 100
-- Возникнет ошибка CHECK, потому что остаток станет отрицательным
UPDATE products
SET quantity = quantity - 100
WHERE name = 'Смартфон';
-- Отменяем всю транзакцию после ошибки
ROLLBACK;
-- Проверяем: количество смартфонов осталось 50,
-- а ошибочная запись в истории не сохранилась
SELECT * FROM products;
SELECT * FROM order_history;

-- ЗАДАНИЕ 3
-- Начинаем транзакцию
BEGIN;
-- Уменьшаем количество ноутбуков на 2
UPDATE products
SET quantity = quantity - 2
WHERE name = 'Ноутбук';
-- Отменяем изменение
ROLLBACK;
-- Проверяем: количество ноутбуков снова 15
SELECT * FROM products;

-- ЗАДАНИЕ 4

-- 1 окно
-- Начинаем транзакцию с уровнем изоляции READ COMMITTED
BEGIN ISOLATION LEVEL READ COMMITTED;
-- Уменьшаем количество смартфонов на 10
UPDATE products
SET quantity = quantity - 10
WHERE name = 'Смартфон';
-- Оставляем транзакцию открытой
-- Сохраняем изменение: теперь смартфонов 40 
COMMIT;

-- 2 окно
-- Начинаем вторую транзакцию
BEGIN ISOLATION LEVEL READ COMMITTED;
-- Проверяем количество смартфонов
-- Пока первая сессия не сделала COMMIT, увидим 50
SELECT * FROM products
WHERE name = 'Смартфон';
-- Повторно проверяем количество смартфонов
-- Теперь увидим 40, потому что первая сессия сделала COMMIT
SELECT * FROM products
WHERE name = 'Смартфон';
-- Завершаем вторую транзакцию
COMMIT;
-- Проверяем итоговое количество товаров
SELECT * FROM products;
-- Проверяем сохранённые операции
SELECT * FROM order_history;