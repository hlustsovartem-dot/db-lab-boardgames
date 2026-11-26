USE `boardgames_shop`;

-- 1. Створюємо користувача 'app_backend'
CREATE USER 'app_backend'@'localhost' IDENTIFIED BY 'pass_secure_456';

-- 2. Дозволяємо ТІЛЬКИ ЧИТАТИ товари, категорії та користувачів
GRANT SELECT ON `boardgames_shop`.`products` TO 'app_backend'@'localhost';
GRANT SELECT ON `boardgames_shop`.`categories` TO 'app_backend'@'localhost';
GRANT SELECT ON `boardgames_shop`.`users` TO 'app_backend'@'localhost';

-- 3. Дозволяємо ЧИТАТИ ТА СТВОРЮВАТИ замовлення (без видалення та редагування)
GRANT SELECT, INSERT ON `boardgames_shop`.`orders` TO 'app_backend'@'localhost';
GRANT SELECT, INSERT ON `boardgames_shop`.`order_items` TO 'app_backend'@'localhost';

-- 4. Застосовуємо зміни
FLUSH PRIVILEGES;
