USE `boardgames_shop`;

-- 1. Створюємо нового користувача 'web_client'
CREATE USER 'web_client'@'localhost' IDENTIFIED BY 'secure_pass_123';

-- 2. Надаємо право ТІЛЬКИ ЧИТАТИ (SELECT) таблицю products
GRANT SELECT ON `boardgames_shop`.`products` TO 'web_client'@'localhost';

-- 3. Оновлюємо привілеї
FLUSH PRIVILEGES;
