-- База данных сервисного центра по ремонту техники
-- СУБД: SQLite

PRAGMA foreign_keys = ON;

-- Удаляем старые таблицы, если они уже существуют
DROP TABLE IF EXISTS repair_orders;
DROP TABLE IF EXISTS devices;
DROP TABLE IF EXISTS clients;

-- 1. Создание таблицы клиентов
CREATE TABLE clients (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    phone TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    registration_date DATE NOT NULL
);

-- 2. Создание таблицы устройств
CREATE TABLE devices (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    device_name TEXT NOT NULL,
    manufacturer TEXT NOT NULL,
    model TEXT NOT NULL,
    serial_number TEXT NOT NULL UNIQUE,
    device_type TEXT NOT NULL
);

-- 3. Создание таблицы заказов на ремонт
CREATE TABLE repair_orders (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    client_id INTEGER NOT NULL,
    device_id INTEGER NOT NULL,
    problem_description TEXT NOT NULL,
    repair_cost REAL NOT NULL CHECK (repair_cost >= 0),
    repair_status TEXT NOT NULL DEFAULT 'in_progress',
    acceptance_date DATE NOT NULL,
    completion_date DATE,
    FOREIGN KEY (client_id) REFERENCES clients(id),
    FOREIGN KEY (device_id) REFERENCES devices(id)
);

-- Добавление клиентов (минимум 5)
INSERT INTO clients (first_name, last_name, phone, email, registration_date) VALUES
('Иван', 'Петренко', '+380501112233', 'ivan.petrenko@example.com', '2026-01-10'),
('Анна', 'Коваленко', '+380671234567', 'anna.kovalenko@example.com', '2026-01-12'),
('Максим', 'Шевченко', '+380931234567', 'max.shevchenko@example.com', '2026-02-01'),
('Ольга', 'Мельник', '+380991234567', 'olga.melnik@example.com', '2026-02-15'),
('Дмитрий', 'Бондаренко', '+380631234567', 'dmytro.bondarenko@example.com', '2026-03-03');

-- Добавление устройств (минимум 8)
INSERT INTO devices (device_name, manufacturer, model, serial_number, device_type) VALUES
('Laptop', 'Lenovo', 'IdeaPad 3', 'LEN-10001', 'Ноутбук'),
('Phone', 'Samsung', 'Galaxy A54', 'SAM-20001', 'Смартфон'),
('Computer', 'HP', 'Pavilion Desktop', 'HP-30001', 'Компьютер'),
('Phone', 'Apple', 'iPhone 13', 'APP-40001', 'Смартфон'),
('Laptop', 'ASUS', 'VivoBook 15', 'ASU-50001', 'Ноутбук'),
('Tablet', 'Samsung', 'Galaxy Tab S8', 'SAM-60001', 'Планшет'),
('Phone', 'Xiaomi', 'Redmi Note 12', 'XIA-70001', 'Смартфон'),
('Monitor', 'Acer', 'Nitro VG240Y', 'ACE-80001', 'Монитор');

-- Добавление заказов на ремонт (минимум 10)
INSERT INTO repair_orders
(client_id, device_id, problem_description, repair_cost, repair_status, acceptance_date, completion_date)
VALUES
(1, 1, 'Не включается ноутбук', 1800, 'in_progress', '2026-04-01', NULL),
(2, 2, 'Разбит экран телефона', 2500, 'completed', '2026-04-02', '2026-04-05'),
(3, 3, 'Компьютер сильно шумит', 900, 'in_progress', '2026-04-03', NULL),
(4, 4, 'Быстро разряжается батарея', 1500, 'completed', '2026-04-04', '2026-04-06'),
(5, 5, 'Не работает клавиатура', 700, 'waiting_for_parts', '2026-04-05', NULL),
(1, 6, 'Поврежден разъем зарядки', 1200, 'in_progress', '2026-04-06', NULL),
(2, 7, 'Не работает динамик', 600, 'completed', '2026-04-07', '2026-04-09'),
(3, 8, 'Мерцает изображение', 2800, 'waiting_for_parts', '2026-04-08', NULL),
(4, 1, 'Замена жесткого диска', 3000, 'in_progress', '2026-04-09', NULL),
(5, 2, 'Проблема с разъемом зарядки', 550, 'completed', '2026-04-10', '2026-04-12');

-- 1. Вывести всех клиентов
SELECT * FROM clients;

-- 2. Найти устройства конкретного производителя
SELECT * FROM devices
WHERE manufacturer = 'Samsung';

-- 3. Найти заказы, ремонт которых еще не завершен
SELECT * FROM repair_orders
WHERE repair_status != 'completed';

-- 4. Найти ремонты стоимостью от 500 до 3000
SELECT * FROM repair_orders
WHERE repair_cost BETWEEN 500 AND 3000;

-- 5. Найти заказы с определенными статусами через IN
SELECT * FROM repair_orders
WHERE repair_status IN ('in_progress', 'waiting_for_parts');

-- 6. Найти устройства, названия которых содержат слово Phone
SELECT * FROM devices
WHERE device_name LIKE '%Phone%';

-- 7. Отсортировать заказы по стоимости ремонта
SELECT * FROM repair_orders
ORDER BY repair_cost ASC;

-- 8. Изменить статус одного заказа на completed
UPDATE repair_orders
SET repair_status = 'completed',
    completion_date = '2026-04-15'
WHERE id = 1;

-- Проверка изменения статуса
SELECT * FROM repair_orders WHERE id = 1;

-- 9. Изменить стоимость одного ремонта
UPDATE repair_orders
SET repair_cost = 1900
WHERE id = 3;

-- Проверка изменения стоимости
SELECT * FROM repair_orders WHERE id = 3;

-- 10. Добавить и удалить тестовый заказ
INSERT INTO repair_orders
(client_id, device_id, problem_description, repair_cost, repair_status, acceptance_date, completion_date)
VALUES
(1, 1, 'Тестовый заказ для удаления', 100, 'in_progress', '2026-04-20', NULL);

DELETE FROM repair_orders
WHERE problem_description = 'Тестовый заказ для удаления';

-- Проверка удаления: тестовый заказ не должен отображаться
SELECT * FROM repair_orders
WHERE problem_description = 'Тестовый заказ для удаления';
