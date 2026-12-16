-- ЗАДАНИЕ 1

-- 1 окно
-- Начинаем транзакцию
BEGIN ISOLATION LEVEL READ COMMITTED;
-- Блокируем строку Ивана для изменения
SELECT * FROM accounts
WHERE id = 1
FOR UPDATE;
-- Пополняем счёт на 100
UPDATE accounts
SET balance = balance + 100
WHERE id = 1;
-- Сохраняем изменения и снимаем блокировку
COMMIT;

-- 2 окно
-- Смотрим баланс Ивана
SELECT * FROM accounts
WHERE id = 1;
-- Пытаемся списать 200
-- Запрос будет ждать, пока первая сессия не выполнит COMMIT
UPDATE accounts
SET balance = balance - 200
WHERE id = 1;
-- Сохраняем изменения
COMMIT;

-- ЗАДАНИЕ 2
-- Восстанавливаем начальные значения
UPDATE accounts SET balance = 1000 WHERE id = 1;
UPDATE accounts SET balance = 2500 WHERE id = 2;

-- 1 окно
BEGIN;
-- Блокируем счёт Ивана
SELECT * FROM accounts
WHERE id = 1
FOR UPDATE;
-- Списываем 500
UPDATE accounts
SET balance = balance - 500
WHERE id = 1;
-- Пытаемся изменить счёт Марии
-- Запрос будет ждать блокировку второй сессии
UPDATE accounts
SET balance = balance + 100
WHERE id = 2;

-- 2 окно
BEGIN;
-- Блокируем счёт Марии
SELECT * FROM accounts
WHERE id = 2
FOR UPDATE;
-- Списываем 300
UPDATE accounts
SET balance = balance - 300
WHERE id = 2;
-- Пытаемся изменить счёт Ивана
-- Возникает взаимная блокировка (deadlock)
UPDATE accounts
SET balance = balance + 100
WHERE id = 1;
-- Проверяем итоговые балансы
SELECT * FROM accounts;

-- ЗАДАНИЕ 4
-- Сначала блокируем счёт Ивана
SELECT * FROM accounts
WHERE id = 1
FOR UPDATE;
-- Затем блокируем счёт Марии
SELECT * FROM accounts
WHERE id = 2
FOR UPDATE;
-- Выполняем изменения
UPDATE accounts
SET balance = balance - 100
WHERE id = 1;
UPDATE accounts
SET balance = balance + 100
WHERE id = 2;
-- Сохраняем изменения
COMMIT;