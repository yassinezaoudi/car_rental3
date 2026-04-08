-- 1. Создание нового пользователя
INSERT INTO users (login, first_name, last_name, email, password_hash)
VALUES (%(login)s, %(first_name)s, %(last_name)s, %(email)s, %(password_hash)s)
RETURNING id;

-- 2. Поиск пользователя по логину
SELECT id, login, first_name, last_name, email, created_at
FROM users
WHERE login = %(login)s;

-- 3. Поиск пользователя по маске имени и фамилии (ILIKE с обеих сторон)
SELECT id, login, first_name, last_name, email, created_at
FROM users
WHERE first_name ILIKE %(first_name)s AND last_name ILIKE %(last_name)s;

-- 4. Добавление автомобиля в парк
INSERT INTO cars (brand, model, year, class, license_plate, daily_rate, status)
VALUES (%(brand)s, %(model)s, %(year)s, %(class)s, %(license_plate)s, %(daily_rate)s, 'available')
RETURNING id;

-- 5. Получение списка доступных автомобилей
SELECT id, brand, model, year, class, license_plate, daily_rate
FROM cars
WHERE status = 'available'
ORDER BY brand, model;

-- 6. Поиск автомобилей по классу (только доступные)
SELECT id, brand, model, year, license_plate, daily_rate
FROM cars
WHERE class = %(class)s AND status = 'available'
ORDER BY daily_rate;

-- 7. Создание аренды (требует проверки пересечений)
-- Проверка, что автомобиль свободен на указанный период
SELECT COUNT(*) = 0 AS is_available
FROM rentals
WHERE car_id = %(car_id)s
  AND status = 'active'
  AND daterange(start_date, end_date, '[)') && daterange(%(start_date)s, %(end_date)s, '[)');
-- Если is_available = true, то вставляем аренду:
INSERT INTO rentals (user_id, car_id, start_date, end_date, status)
VALUES (%(user_id)s, %(car_id)s, %(start_date)s, %(end_date)s, 'active')
RETURNING id;
-- И обновляем статус автомобиля:
UPDATE cars SET status = 'rented' WHERE id = %(car_id)s;

-- 8. Получение активных аренд пользователя
SELECT r.id, r.start_date, r.end_date, r.status,
       c.brand, c.model, c.year, c.license_plate, c.daily_rate
FROM rentals r
JOIN cars c ON r.car_id = c.id
WHERE r.user_id = %(user_id)s AND r.status = 'active'
ORDER BY r.start_date;

-- 9. Завершение аренды
-- Вычисляем стоимость и завершаем аренду
UPDATE rentals
SET end_date = NOW(),
    total_cost = EXTRACT(EPOCH FROM (NOW() - start_date)) / 86400 * c.daily_rate,
    status = 'completed'
FROM cars c
WHERE rentals.id = %(rental_id)s
  AND rentals.user_id = %(user_id)s
  AND rentals.car_id = c.id
  AND rentals.status = 'active'
RETURNING rentals.id;
-- Затем освобождаем автомобиль:
UPDATE cars
SET status = 'available'
WHERE id = (SELECT car_id FROM rentals WHERE id = %(rental_id)s);

-- 10. История аренд пользователя
SELECT r.id, r.start_date, r.end_date, r.total_cost, r.status,
       c.brand, c.model, c.year, c.license_plate
FROM rentals r
JOIN cars c ON r.car_id = c.id
WHERE r.user_id = %(user_id)s
ORDER BY r.start_date DESC;